echo "$ Current Directory..."
pwd
ls
mkdir new-test-data
cd new-test-data
echo "$ Current Directory..."
pwd
echo "$ Listing all files..."
cat >> some.txt << 'END'
Hello Andrew, from new text file
END
echo "$ Listing all files, again..."
ls
echo "$ Displaying text.."
cat some.txt
rm -r some.txt
cd ..
echo "$ Current Directory..."
pwd
echo "$ Removing new-test-data"
rm -r new-test-data
echo "$ Listing all files, again..."
ls