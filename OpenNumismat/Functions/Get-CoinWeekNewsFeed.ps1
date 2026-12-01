function Get-CoinWeekNewsFeed {
    <#
    .SYNOPSIS
    Retrieves the latest news feed from CoinWeek.
    .DESCRIPTION
    This function fetches the latest news articles from CoinWeek's RSS feed and displays the title, publication date, and link for each article.
    .COMPONENT
    RSS Feed Retrieval
    .EXAMPLE
    Get-CoinWeekNewsFeed

    This command retrieves and displays the latest news articles from CoinWeek.
    .NOTES
    Developed by: ITNinja01
    Date: 12-01-2026
    Version: 1.0.0
    #>

    Write-Host "Fetching the latest news feed from CoinWeek..." -ForegroundColor Green

    $CoinWeekNewsFeed = Invoke-RestMethod -Uri 'https://coinweek.com/feed/' 
    $CoinWeekNewsFeed | select-object title, pubDate, link | format-list
}