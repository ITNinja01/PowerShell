function Get-GradeReport {
    <#
.SYNOPSIS
The report includes each grade and the corresponding percentage of coins that fall into that grade.
.DESCRIPTION
This function generates a report that shows the distribution of coin grades as percentages of the total number of coins.
.COMPONENT
OpenNumismat
.NOTES
Developer: ITNinja01
Date: 12-26-2026
Version: 1.0.0
#>

    Test-JSONConnection

    if (Test-Path $global:JsonCoins) {
        $Coins = Get-Content -Path  $JsonCoins -raw | ConvertFrom-Json

        # Define the list of grades to include in the report
        $Grades = @(
            "01"
            "02"
            "03"
            "04"
            "06"
            "08"
            "10"
            "12"
            "15"
            "20"
            "25"
            "30"
            "35"
            "40"
            "45"
            "50"
            "53"
            "55"
            "58"
            "60"
            "61"
            "62"
            "63"
            "64"
            "65"
            "66"
            "67"
            "68"
            "69"
            "70"
            "Ungradable"
        )
        
        $ReportData = [System.Collections.Generic.List[Object]]::new()
       
        $TotalCoins = $coins.coins.Count
       
        foreach ($Grade in $Grades) {
            $GradeCoins = $Coins.coins | Where-Object { $_.grade -like "*$Grade*" }
            $TotalGradeCoins = $GradeCoins.Count
            
            <#
            .SYNOPSIS
            Calculate the percentage of coins that fall into the current grade relative to the total number of coins in the dataset
            .DESCRIPTION
            This calculation determines the proportion of coins that belong to the current grade compared to the total number of coins in the dataset. Had to add rounding to ensure accurate percentage representation with '[MidpointRounding]::AwayFromZero' to avoid floating-point inaccuracies.
            #>
            $Percentage = [math]::Round(
                ([decimal]$TotalGradeCoins / [decimal]$TotalCoins) * 100,
                2,
                [MidpointRounding]::AwayFromZero
            )
         
            $ReportData.Add([PSCustomObject]@{
                    Grade      = $Grade
                    Percentage = $Percentage
                }
                )
        }
    }   
Write-Output $ReportData
}  