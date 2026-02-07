#!/bin/bash
for y in $(seq 2000 2040); do
  for mm in $(seq -w 1 31); do
    for dd in $(seq -w 1 31); do
      printf "%s/%s/%s\n" "$y" "$mm" "$dd"
    done
  done
done > dates_YYYYxxxx.txt

for y in $(seq 2000 2040); do
  for mm in $(seq 1 31); do
    for dd in $(seq 1 31); do
      printf "%s/%s/%s\n" "$y" "$mm" "$dd"
    done
  done
done > dates_YYYYxx.txt

for y in $(seq 2000 2040); do
  for mm in $(seq -w 1 12); do
    for dd in $(seq -w 1 31); do
      printf "%s/%s/%s\n" "$y" "$mm" "$dd"
    done
  done
done > dates_YYYYMMDD.txt

for y in $(seq 2000 2040); do
  for mm in $(seq 1 12); do
    for dd in $(seq -w 1 31); do
      printf "%s/%s/%s\n" "$y" "$dd" "$mm"
    done
  done
done > dates_YYYYDDMM.txt

for y in $(seq 2000 2040); do
  for mm in $(seq -w 1 12); do
    for dd in $(seq -w 1 31); do
      printf "%s/%s/%s\n" "$dd" "$mm" "$y"
    done
  done
done > dates_DDMMYYYY.txt

for y in $(seq 2000 2040); do
  for mm in $(seq -w 1 12); do
    for dd in $(seq -w 1 31); do
      printf "%s/%s/%s\n" "$mm" "$dd" "$y"
    done
  done
done > dates_MMDDYYYY.txt
