#!/bin/bash
sed -i "s/#SOLR_HOST=\"192.168.1.1\"/SOLR_HOST=\"$HOSTNAME\"/" /etc/default/solr.in.sh