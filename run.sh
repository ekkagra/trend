git pull
uv run compute.py
if [[ 0 -eq `git diff --name-only | wc -l` ]]; then
	echo "no changes"
	exit;
fi
echo "changes detected"
git add -u
git commit -m "update"
git push
rm data/nifty50/*.csv
