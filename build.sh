#!/usr/bin/env bash
# Build script for Render

# Install system dependencies for WeasyPrint
apt-get update
apt-get install -y \
    libpango-1.0-0 \
    libpangoft2-1.0-0 \
    libharfbuzz0b \
    libfribidi0 \
    libgdk-pixbuf2.0-0 \
    shared-mime-info

# Install Python dependencies
pip install --upgrade pip
pip install -r requirements.txt
