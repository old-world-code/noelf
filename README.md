# noelf

A minimal /lib/ld.so for raw binaries.

## build
make

## run
make run

## enjoy

```
$ ndisasm LD | wc -l
7975

$ ndisasm ld | wc -l
4599

$ ndisasm mkdir.bin | wc -l
18
```

