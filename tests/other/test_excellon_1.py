# -*- coding: utf-8 -*-
"""
Created on Sun Jan 05 13:30:47 2014

@author: jpcaram
"""

import os
import pytest
from camlib import Gerber, Excellon


def test_excellon_1():
    """
    Test Excellon parsing with accompanying Gerber file.
    """
    # Use absolute path relative to this test file
    test_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

    gerber_filename = os.path.join(test_dir, "KiCad_Squarer-F_Cu.gtl")
    excellon_filename = os.path.join(test_dir, "KiCad_Squarer.drl")

    # Skip if test data files don't exist
    if not os.path.exists(gerber_filename):
        pytest.skip(f"Test data file not found: {gerber_filename}")
    if not os.path.exists(excellon_filename):
        pytest.skip(f"Test data file not found: {excellon_filename}")

    # Gerber. To see if the Excellon is correct
    g = Gerber()
    g.parse_file(gerber_filename)
    g.create_geometry()

    ex = Excellon()
    ex.parse_file(excellon_filename)
    ex.create_geometry()

    # Verify geometry was created
    assert g.solid_geometry is not None
    assert ex.solid_geometry is not None
