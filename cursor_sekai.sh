ZIP_URL=$1

wget "$ZIP_URL" -O /tmp/cursor.zip
rm -rf /tmp/cursor
mkdir -p /tmp/cursor
unzip /tmp/cursor.zip -d /tmp/cursor

# Some install.inf files have utf-8 issues so convert them.
iconv -f cp1251 -t utf8 -o /tmp/cursor/install_conv.inf /tmp/cursor/install.inf

# win2xcurtheme doesn't work with Scheme.Reg,Wreg change it to Scheme.Reg
sed -iE 's/Scheme.Reg,Wreg/Scheme.Reg/g' /tmp/cursor/install_conv.inf 

CURSOR_NAME=$(sed -nE 's/SCHEME_NAME\s+= "(.+)"/\1/p' /tmp/cursor/install_conv.inf | sed 's/\r//')

if [ -z "${CURSOR_NAME}" ]; then
  echo "Couldn't get cursor name, exiting..."
  exit 0
fi

mkdir -p /tmp/cursors
mkdir -p "/tmp/cursors/$CURSOR_NAME"
mkdir -p "/tmp/cursors/$CURSOR_NAME/cursors"

cat >"/tmp/cursors/$CURSOR_NAME/index.theme" <<EOL
[Icon Theme]
Name = $CURSOR_NAME
Comment = Exported cursor from $CURSOR_NAME 
Example = default
EOL

win2xcurtheme "/tmp/cursor/install_conv.inf" -o "/tmp/cursors/$CURSOR_NAME/cursors"

echo "Cursor theme created at /tmp/cursors/$CURSOR_NAME"
