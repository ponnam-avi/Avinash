to do

- /configs/aem-packages.json -> need to adapt packages so they match the required packages for HP

- /configs/awslogs/sssd-awslogs.conf.tftpl -> probably contains references to reliant specific logs, need to adapt

- /configs/maven.settings.xml.tftpl -> might need changes to maven configs/repo urls

- aem-ssl-certs -> contains reference to reliant cert in locals. Should we change the variable name here? (and as well in locals?)

- author-dispatcher.tf -> contains some "nrg_stage_author_" text, should we change this? (line 52)

- backend.rf _> do we need to chagne anything here?

- cloudfront-reliant-content.tf -> renamed to cloudfront-hp-content.tf   and changed relevant domain names

- cloudfront-reliant-www.tf -> renamed to cloudfront-hp-www.tf   and changed relevant domain names

- outputs.tf -> renamed cloudfront modules

- locals.tf -> needs most variable data changed

- secrets.tf -> contains some reference to reliant certs, might need to be changed
