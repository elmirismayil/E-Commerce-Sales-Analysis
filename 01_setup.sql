create database OlistDB
go
use OlistDB
go

create table customers(
	customer_id varchar(50) primary key,
	customer_unique_id varchar(50) not null,
	customer_zip_code_prefix varchar(50) null,
	customer_city varchar(50) null,
	customer_state varchar(50) null
)

create table category_name(
	product_category_name varchar(50) primary key,
	product_category_name_english varchar(50) null
)

create table products(
	product_id varchar(50) primary key,
	product_category_name varchar(50) null references category_name(product_category_name),
	product_name_lenght int null,
	product_description_lenght int null,
	product_photos_qty int null,
	product_weight_g int null,
	product_length_cm int null,
	product_height_cm int null,
	product_width_cm int null
)

create table sellers(
	seller_id varchar(50) primary key,
	seller_zip_code_prefix varchar(50) null,
	seller_city varchar(50) null,
	seller_state varchar(50) null
)
create table geolocation(
	geolocation_zip_code_prefix varchar(50) null,
	geolocation_lat float null,
	geolocation_lng float null,
	geolocation_city varchar(50) null,
	geolocation_state varchar(5) null
)
create table orders(
	order_id varchar(50) primary key,
	customer_id varchar(50) not null references customers(customer_id),
	order_status varchar(20) null,
	order_purchase_timestamp datetime null,
	order_approved_at datetime null,
	order_delivered_carrier_date datetime null,
	order_delivered_customer_date datetime null,
	order_estimated_delivery_date datetime null
)

create table order_items(
	order_id varchar(50) not null references orders(order_id),
	order_item_id int not null,
	product_id varchar(50) not null references products(product_id),
	seller_id varchar(50) not null references sellers(seller_id),
	shipping_limit_date datetime null,
	price decimal(10,2) null,
	freight_value decimal(10,2) null,
	primary key(order_id, order_item_id)
)
create table payments(
	order_id varchar(50) not null references orders(order_id),
	payment_sequential int not null,
	payment_type varchar(20) null,
	payment_installments int null,
	payment_value decimal(10,2) null,
	primary key (order_id, payment_sequential)
)
create table reviews(
	review_id varchar(50) not null,
	order_id varchar(50) not null,
	review_score int null,
	review_comment_title varchar(200) null,
	review_comment_message varchar(max) null,
	review_creation_date datetime null,
	review_answer_timestamp datetime null
)
bulk insert customers
from 'C:\Users\asus\Downloads\olist\customers.csv'
with(format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert category_name
from 'C:\Users\asus\Downloads\olist\category_name.csv'
with(format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert products
from 'C:\Users\asus\Downloads\olist\products.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert sellers
from 'C:\Users\asus\Downloads\olist\sellers.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert geolocation
from 'C:\Users\asus\Downloads\olist\geolocation.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert orders
from 'C:\Users\asus\Downloads\olist\orders.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert order_items
from 'C:\Users\asus\Downloads\olist\order_items.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert payments
from 'C:\Users\asus\Downloads\olist\payments.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)

bulk insert reviews
from 'C:\Users\asus\Downloads\olist\reviews.csv'
with (format='csv', firstrow=2, fieldterminator=',', rowterminator='0x0a',
codepage='65001', tablock)
select * from reviews
alter table reviews alter column order_id varchar(50) not null;
alter table reviews alter column review_id varchar(50) not null;

alter table reviews add constraint pk_reviews primary key (review_id, order_id);

alter table reviews add constraint fk_reviews_orders foreign key (order_id) references orders(order_id);

