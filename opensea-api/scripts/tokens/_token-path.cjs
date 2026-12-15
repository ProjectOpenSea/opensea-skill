const value = process.argv[2]
if (!value || value === "." || value === "..") process.exit(1)
process.stdout.write(encodeURIComponent(value))
