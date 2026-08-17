# Colorful Stage Cursors

> [!CAUTION] 
> I do not own these cursors. The original cursors are from https://colorfulstage.com/media/download/

Converted cursors are in the releases.

Updated for new ones like Ena Shinonome.

# things used for doing this

## grab the links from site

```js
let links = ""
document.querySelectorAll(".dlBtn").forEach(x => {
    links += x.querySelector("a").href
    links += "\n"
});
console.log(links)
```

save the output to a file.

## iteratively use the script on the links

```bash
xargs -a cursorlinks.txt -I {} ./cursor_sekai.sh {}
```
## archive into tar.gz

(inside /tmp/cursors)
```
find . -mindepth 1 -maxdepth 1 -type d | xargs -I {} tar czvf "$(basename {}).tar.gz" {}
```
