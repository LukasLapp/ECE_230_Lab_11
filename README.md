# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names

Lukas Lapp, Evyn Anderson, Jordan McDonald

## Summary

In this lab we built two types of clock dividers using flip-flops on the Basys 3 board. We started out creating a ripple counter using T flip-flops , where each stage divides the clock by 2, and then displays each stage on the LEDs. Then, we designed a modulo-6 counter using D flip-flops, a full adder, and comparison logic to count up, reset at 6, and toggle an output, ultimately dividing the clock by 12. Overall this lab demonstrated how different counter designs can be used to slow down a fast clock signal so it can be seen on LEDs.

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?

The mod counter needs to go from high to low to high. Looking at the timing diagram, at the first clock signal we reach, the output is still low, so we need to do a second count in order to reach an output of high.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?

The ring counter shows all 1’s on the first clock cycle because, when the circuit starts, all the flip-flops can power up in the same state. On the first clock pulse, these 1’s shift through the counter, so all the outputs become 1. This happens just because of how the flip flops start, not because of how the counter is intended to work. 

### 3 - What width of ring counter would you use to get to an output of ~1KHz?

The output frequency is equal to the frequency of the clock divided by the output frequency, so if we wanted an output of 1KHz and out clock is 100MHz, our width of ring counter would be 100,000.

