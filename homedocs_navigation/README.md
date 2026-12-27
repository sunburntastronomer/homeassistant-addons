# Homedocs (Navigation)

[Homedocs](https://github.com/wendevlin/homedocs) 4.0.0-beta.2 by Wendelin Peleska, with these additions:

- **Previous**, **Up** and **Next** links with page names below every page
- The date a page was last edited in its footer (the time its file was last changed)
- On phones, the page list keeps its position and open folders between visits
- Links that start with `/`, such as `/config/devices/dashboard`, open that Home Assistant page in a new tab

The page links and date are also in shared folders. Pages live in `/addon_configs/<repo>_homedocs_navigation`. On the first
start they are copied once from `/config/homedocs`, which is not changed.

The changes are in [navigation.patch](navigation.patch). [build-app.sh](build-app.sh) applies them to the
upstream code and makes `app.tar.gz`, which Home Assistant installs.
