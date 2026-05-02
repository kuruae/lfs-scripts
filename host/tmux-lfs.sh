#!/bin/bash

tmux new-session -s mysession "su - user -s /bin/bash -c 'source ~/.bashrc; exec bash'"
