icinga
======

Installation
------------

https://icinga.com/docs/get-started/latest/

https://wiki.archlinux.org/title/Icinga

### `icinga2`

Start the `icinga` service, execute the API setup comand inside it, then restart
the service:

    # icinga2 api setup

Add a user account for the web interface and restart the service once more:

    # cat >> /etc/icinga2/conf.d/api-users.conf <<'EOF'
    object ApiUser "icingaweb2" {
        password = "***"
        permissions = [
            "actions/*",
            "config/query",
            "config/modify",
            "console",
            "objects/modify/*",
            "objects/query/*",
            "status/query",
        ]
    }

Create the data base:

    # podman exec --interactive postgresql \
        createuser --createdb --pwprompt icinga
    # podman exec postgresql \
        createdb --username icinga --encoding UTF8 icinga

### `icingadb`

Create the data base:

    # podman exec --interactive postgresql \
        createuser --createdb --pwprompt icingadb
    # podman exec postgresql \
        createdb --username icingadb --encoding UTF8 icingadb

Start a container with the `icinga-web` image and load the data base schema:

    # psql --hostname postgresql --username icingadb icingadb \
        < /usr/share/icingadb/schema/pgsql/schema.sql

Add a user account for the web interface and restart the service once more:

    # cat >> /etc/icinga2/conf.d/api-users.conf <<'EOF'
    object ApiUser "icingadb-web" {
        password = "***"
        permissions = [
            "actions/*",
            "objects/query/*",
            "objects/modify/*",
            "status/query",
        ]
    }

Execute the API setup comand and restart the service:

    # icinga2 feature enable icingadb

### `icingaweb2`

Create the data bases:

    # for x in icinga icingaweb2 icingaweb2_director; do \
        podman exec --interactive postgresql \
            createuser --createdb --pwprompt "$x"; \
        podman exec postgresql \
            createdb --username "$x" --encoding UTF8 "$x"; \
    done

Create a setup token:

    # icinga/icinga.sh web cli setup token create

Start the `web` and `nginx` services, go to the `/setup` page, and follow the
steps there.

Upgrade
-------

Apply the new database schema for each component:

    # psql \
        --username icinga --dbname icinga \
        < /usr/share/icinga2-ido-pgsql/schema/upgrade/$version.sql
    # psql \
        --username icingaweb2 --dbname icingaweb2 \
        < /usr/share/webapps/icingaweb2/schema/pgsql-upgrades/$version.sql
