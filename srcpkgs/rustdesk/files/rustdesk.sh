#!/bin/sh
export LD_LIBRARY_PATH="/usr/lib/rustdesk/rustdesk/lib:/usr/lib/rustdesk${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec /usr/lib/rustdesk/rustdesk/rustdesk "$@"