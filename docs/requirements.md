# RabbitDB Requirements

## User stories

### US-01: Automatic rabbit number

As a farmer, I want to leave the rabbit number blank,
so that the app chooses one for me.

Acceptance criteria:

- If R-0001 and R-0003 are taken, the new rabbit gets R-0002.
- A dead rabbit's number can be used again.
- A sold rabbit's number cannot be used again.
