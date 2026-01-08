# dpgdemo - D lang d-mystified!!

## A demo app in the D language, using PostgreSQL

## To my amazement, it is a lot simpler language

## Features

### 1. Formatting

```d
writef("Id %6d Price: %10.2f\n", id.as!int, price.as!double);
```

### 2. DB Connectivity

#### Global scope


```d
Connection db;

void main() {
    db = Connection("host=localhost port=5432 dbname=your_dbname user=your_username password=your_password");
}
```

## Compiling & Running

1. Command line

```d
 dub build --build=release --compiler=dmd --force
```

2. Script (drun; chmod +x drun)

```D
 dub build --build=release --compiler=dmd --force
```

### Run:

```D
./dpgdemo
```

## Benchmarks (local)


  Mode     | Speed (Avg)    | Time (Avg)   | Row count
-----------|----------|---------|----------
  **With display** | 67255 rows / sec | 47ms | 3161
  **Without display** | 121576 rows / sec | 26ms | 3161
