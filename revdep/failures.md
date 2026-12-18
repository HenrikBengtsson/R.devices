# BatChef (1.2.0)

* GitHub: <https://github.com/zuinelena3/BatChef>
* Email: <mailto:elena.zuin.3@phd.unipd.it>

Run `revdepcheck::revdep_details(, "BatChef")` for more info

## In both

*   checking examples ... ERROR
     ```
     ...
     patching file Misc/NEWS.d/next/macOS/2026-08-05-02-02-33.gh-issue-153711.pO9fFb.rst
     patching file configure
     patching file configure.ac
     => ./configure --prefix=/wynton/home/cbi/hb/.pyenv/versions/3.12.3 --enable-shared --libdir=/wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib --enable-shared --enable-optimizations --with-lto
     => make -j 48
     => make install
     
     BUILD FAILED (Rocky Linux 8.10 using python-build 2.9.1-9-g2cd1a42)
     
     Inspect or clean up the working tree at /scratch/hb/RtmpGkyHOq/working_dir/python-build.20261218104913.891766
     Results logged to /scratch/hb/RtmpGkyHOq/working_dir/python-build.20261218104913.891766.log
     
     Last 10 log lines:
     /usr/bin/install -c -m 755 Modules/syslog.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/syslog.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/termios.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/termios.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_posixshmem.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_posixshmem.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_multiprocessing.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_multiprocessing.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_ctypes.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_ctypes.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_curses.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_curses.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_curses_panel.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_curses_panel.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install -c -m 755 Modules/_sqlite3.cpython-312-x86_64-linux-gnu.so /wynton/home/cbi/hb/.pyenv/versions/3.12.3/lib/python3.12/lib-dynload/_sqlite3.cpython-312-x86_64-linux-gnu.so
     /usr/bin/install: cannot stat 'Modules/_sqlite3.cpython-312-x86_64-linux-gnu.so': No such file or directory
     make: *** [Makefile:2083: sharedinstall] Error 1
     Error: installation of Python 3.12.3 failed
     Execution halted
     ```

*   R CMD check timed out


