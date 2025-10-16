<!-- https://dbdiagram.io/ -->

// Use DBML to define your database structure
// Docs: https://dbml.dbdiagram.io/docs

Table users {
id integer [primary key]
name varchar
email varchar
registered_at timestamp
}

Table organizers {
id integer [primary key]
user_id integer [not null]
company_name varchar
}

Table events {
id integer [primary key]
title varchar
description text
event_date date
organizer_id integer [not null]
}

Table tickets {
id integer [primary key]
user_id integer [not null]
event_id integer [not null]
status varchar [note: 'active, used, refunded']
price decimal
purchase_date timestamp
}

Table ticket_history {
id integer [primary key]
ticket_id integer [not null]
old_status varchar
new_status varchar
changed_at timestamp
note text
}

// Relationships
Ref: organizers.user_id > users.id
Ref: events.organizer_id > organizers.id
Ref: tickets.user_id > users.id
Ref: tickets.event_id > events.id
Ref: ticket_history.ticket_id > tickets.id
