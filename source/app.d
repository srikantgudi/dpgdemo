import std.stdio;
import dpq.connection;
import dpq.query;
import dpq.result;
import std.conv;  
import std.datetime.stopwatch : StopWatch, AutoStart;
import std.array;

Connection db;


void getResultRef(ref Result res, ref ulong count, string table, string columns, string join="", string where="") {
	string sql = "SELECT " ~ columns ~ " FROM " ~ table;
	if (join.length) {
		sql ~= " JOIN " ~ join;
	}
	if (where.length) {
		sql ~= " WHERE " ~ where;
	}
	Query q = db.Query(sql);
	res = q.run();
	count = res.array().length;
}

Result getResult(string table, string columns, string join="", string where="") {
	string sql = "SELECT " ~ columns ~ " FROM " ~ table;
	if (join.length) {
		sql ~= " JOIN " ~ join;
	}
	if (where.length) {
		sql ~= " WHERE " ~ where;
	}
	Query q = db.Query(sql);
	return q.run();
}

void main(string[] args) {
	auto sw = StopWatch(AutoStart.yes);
	bool canLoop = args.length > 1;
    
	db = Connection("host=localhost port=5432 dbname=northwind user=your_username password=your_password");

	auto totalrows = 0;
	ulong catCount, prodCount, custCount, ordCount, odCount;
	Result R;
	// ulong Count = 0;


	getResultRef(R,catCount,"categories", "category_id, category_name, description");
	writef("\n* CATEGORIES : %d\n", catCount);
	totalrows += catCount;

	if (canLoop) {
		foreach (c; R) {
			writef("%6d | %-30s | %s\n", c[0].as!short, c[1].as!string, c[2].as!string);
		}
	}
	
    getResultRef(R,prodCount,"products", "product_id, product_name, unit_price");
	writef("\n* PRODUCTS: %d\n",prodCount);
	totalrows += prodCount;

	if (canLoop) {
		foreach(row; R) {
			writef("%6d | %-40.40s | %10.2f\n", row[0].as!short, row[1].as!string, row[2].as!float);
		}
	}

	getResultRef(R, custCount,"customers","customer_id,company_name,city,country");
	totalrows += custCount;
	writef("\n* CUSTOMERS: %d\n", custCount);
	if (canLoop) {
		foreach(row; R) {
			writef("%7s | %-40.40s | %-20s | %-20s\n", row[0].as!string, row[1].as!string, row[2].as!string, row[3].as!string);
		}
	}

	getResultRef(R, ordCount,"orders","order_id, order_date, shipped_date");
	totalrows += ordCount;
	writef("\n* ORDERS: %d\n", ordCount);

	if (canLoop) {
		foreach(row; R) {
			writeln(row[0], row[1]);
			// writef("%7d | %-20s | %-20s\n", row[0].as!int, row[1].as!string, row[2].as!string);
		}
	}

    getResultRef(R,odCount, "order_details", "od_order_id, product_name, quantity, od_unit_price", "products ON product_id = od_product_id");
	totalrows += odCount;
	writef("\n* ORDER DETAILS: %d\n", odCount);
	if (canLoop) {
		foreach(row; R) {
			writef("%7d | %-40.40s | %6d | %10.2f\n", row[0].as!short, row[1].as!string, row[2].as!short, row[3].as!float);
		}
	}

    sw.stop();

	auto elapsed = sw.peek.total!"msecs";
	if (canLoop) {
		writef("\n\n%20s #: %6d\n", "Categories", catCount);
		writef("%20s #: %6d\n", "Products", prodCount);
		writef("%20s #: %6d\n", "Customers", custCount);
		writef("%20s #: %6d\n", "Orders", ordCount);
		writef("%20s #: %6d\n", "Order Details", odCount);
	}
	writef("\n\ntime taken %dms for %d rows \n",elapsed, totalrows);
	writef("\nThat is %d rows / sec \n\n", (totalrows * 1000 / elapsed));

}
