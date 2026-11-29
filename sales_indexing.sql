/*
users

Login OPtimize ----> email
     Profile Data OPtimize ----> email.id---> Primary Key(Auto Index)

*/


CREATE INDEX indx_users_email ON users(email);



/*
categories

Login OPtimize ----> email
     User wise categories OPtimize ----> user_id

*/

CREATE INDEX indx_categories_user_id ON categories(user_id);




