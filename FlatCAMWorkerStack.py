from PyQt5 import QtCore
from FlatCAMWorker import Worker
import multiprocessing


class WorkerStack(QtCore.QObject):

    worker_task = QtCore.pyqtSignal(dict)               # 'worker_name', 'func', 'params'
    thread_exception = QtCore.pyqtSignal(object)

    def __init__(self):
        super(WorkerStack, self).__init__()

        self.workers = []
        self.threads = []
        self.load = {}                                  # {'worker_name': tasks_count}

        # Create workers crew
        for i in range(0, 2):
            worker = Worker(self, 'Slogger-' + str(i))
            thread = QtCore.QThread()

            worker.moveToThread(thread)
            thread.started.connect(worker.run)
            worker.task_completed.connect(self.on_task_completed)

            thread.start()

            self.workers.append(worker)
            self.threads.append(thread)
            self.load[worker.name] = 0

    def __del__(self):
        self.stop()

    def stop(self):
        """Properly stop all worker threads."""
        from PyQt5 import QtWidgets
        import sip

        # Disconnect all signals first to prevent slot calls during shutdown
        try:
            self.worker_task.disconnect()
        except TypeError:
            pass  # No connections

        for worker in self.workers:
            try:
                worker.task_completed.disconnect()
            except TypeError:
                pass  # No connections

        # Request interruption and quit all threads
        for thread in self.threads:
            thread.requestInterruption()
            thread.quit()

        # Process any pending events in main thread while waiting
        app = QtWidgets.QApplication.instance()

        # Wait for all threads with periodic event processing
        for thread in self.threads:
            for _ in range(20):  # Up to 2 seconds total
                if not thread.isRunning():
                    break
                if app:
                    app.processEvents()
                thread.wait(100)

            if thread.isRunning():
                thread.terminate()
                thread.wait(100)

        # Explicitly delete worker objects to prevent PyQt crash
        for worker in self.workers:
            try:
                sip.delete(worker)
            except Exception:
                pass

        self.workers.clear()
        self.threads.clear()

    def add_task(self, task):
        worker_name = min(self.load, key=self.load.get)
        self.load[worker_name] += 1
        self.worker_task.emit({'worker_name': worker_name, 'fcn': task['fcn'], 'params': task['params']})

    def on_task_completed(self, worker_name):
        self.load[str(worker_name)] -= 1
