List all bids in the bids folder with their status.

Filter: $ARGUMENTS (optional: --all, --draft, --submitted)

## Instructions

1. **Scan Bids Folder**
   Find all folders in `./bids/` matching pattern `bid-*`

2. **Read Bid Metadata**
   For each bid, extract from README.md:
   - Name (from folder)
   - Created date (from folder name)
   - Status
   - Progress (count completed checkboxes)

3. **Check Active Bid**
   Read `.active-bid` to mark current active bid

4. **Apply Filters**
   - `--all` or empty: show all
   - `--draft`: status = Draft
   - `--submitted`: status = Submitted

5. **Display Results**
   Sort by creation date (newest first), mark active with `*`
