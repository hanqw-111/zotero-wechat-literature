param([Parameter(Mandatory=$true)][string]$Path)
$ErrorActionPreference='Stop'
$html=Get-Content -LiteralPath $Path -Raw -Encoding UTF8
$checks=[ordered]@{
 'theme masthead' = '<section[^>]*border-bottom:3px solid #1e7565'
 'lead card' = '<section[^>]*background-color:#edf5ef[^>]*border-left:4px solid #286c4c'
 'lead title' = '>导读</p>'
 'bold contribution' = '<strong[^>]*>文章的核心贡献：</strong>'
 'metadata card' = '<section[^>]*background-color:#f0f6ef[^>]*border-left:3px solid #448b67'
 'metadata label' = '>论文信息</p>'
 'number badge' = '<h2[^>]*color:#176355[^>]*>\s*<span[^>]*background:#1e7565[^>]*>\d{2}</span>'
 'paragraph typography' = 'font-size:16px;color:#22322e;line-height:1\.85'
 'source separation' = '来源与图表版权'
}
if($html -match '<h3\b'){$checks['subhead']='(?s)<h3[^>]*color:#145542[^>]*border-left:4px solid #57a082'}
if($html -match '<table\b'){$checks['table header']='<th[^>]*background:#256957;color:#fff'}
if($html -match '<img\b'){$checks['figure card']='(?s)<section[^>]*border:1px solid #e4e9df[^>]*>\s*<img\b'}
$bad=@($checks.GetEnumerator()|Where-Object{$html -notmatch $_.Value}|ForEach-Object Key)
if($bad.Count){throw ('Visual template check failed: '+($bad -join ', '))}
'Visual template check PASS: '+($checks.Keys -join ', ')
