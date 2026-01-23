Set the active bid for subsequent commands.

Bid to activate: $ARGUMENTS

## Instructions

1. **Find Available Bids**
   List all folders in `./bids/` matching pattern `bid-*`

2. **Handle Selection**
   - If bid name provided: search for exact or partial match
   - If no name provided: list all bids and ask user to select

3. **Validate Bid**
   - Check folder exists
   - Check README.md exists

4. **Set Active Bid**
   Write selected path to `.active-bid` file

5. **Show Bid Summary**
   Display: name, created date, status, progress checklist
