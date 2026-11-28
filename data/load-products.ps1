
# Load products into DynamoDB via HTTP API directly (avoids AWS CLI JSON quoting issues on Windows)
$endpoint = "http://localhost:4566"
$region = "us-east-1"
$tableName = "ecommerce-products"

$products = Get-Content "$PSScriptRoot\products.json" | ConvertFrom-Json

$headers = @{
    "Content-Type"         = "application/x-amz-json-1.0"
    "X-Amz-Target"         = "DynamoDB_20120810.PutItem"
    "X-Amz-Security-Token" = "test"
    "Authorization"        = "AWS4-HMAC-SHA256 Credential=test/20260101/$region/dynamodb/aws4_request, SignedHeaders=content-type;host;x-amz-date;x-amz-target, Signature=test"
    "X-Amz-Date"           = (Get-Date -Format "yyyyMMddTHHmmssZ")
}

$successCount = 0
foreach ($p in $products) {
    $body = @{
        TableName = $tableName
        Item      = @{
            product_id  = @{ S = $p.product_id }
            name        = @{ S = $p.name }
            description = @{ S = $p.description }
            price       = @{ N = "$($p.price)" }
            stock       = @{ N = "$($p.stock)" }
            category    = @{ S = $p.category }
            image_url   = @{ S = $p.image_url }
        }
    } | ConvertTo-Json -Depth 10 -Compress

    try {
        $response = Invoke-WebRequest -Uri "$endpoint" `
            -Method POST `
            -Headers $headers `
            -Body $body `
            -UseBasicParsing `
            -ErrorAction Stop
        $successCount++
        Write-Host "OK: $($p.product_id) - $($p.name)"
    } catch {
        Write-Host "FAIL: $($p.product_id) - $($_.Exception.Message)"
    }
}

Write-Host "`nLoaded $successCount / $($products.Count) products"
