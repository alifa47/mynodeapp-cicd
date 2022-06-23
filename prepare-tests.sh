pwd
ls
mkdir new-test-data
cd new-test-data
cat >> some.txt << 'END'
some stuff here
more stuff
END
ls
cat some.txt
rm -r some.txt
ls
