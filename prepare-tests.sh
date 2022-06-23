pwd
ls
mkdir new-test-data
cd new-test-data
echo "listing all files"
cat >> some.txt << 'END'
Hello from new text file
END
echo "listing all files"
ls
echo "displaying text"
cat some.txt
rm -r some.txt
cd ..
pwd
