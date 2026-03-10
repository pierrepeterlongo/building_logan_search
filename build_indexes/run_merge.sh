  #!/bin/bash
  mkdir /tmp/data
  echo "$params.blob_config" > ./config.yaml
  blobfuse2 mount /tmp/data/ --config-file ./config.yaml --tmp-path=/mnt/resource/blobfusetmp2 --default-working-dir /tmp 
  index_location=/tmp/data/$params.libking
  original_index=index_$params.libking

  if [ -z "$params.subindex" ]; then
    subindex=""
  else
    subindex="_$params.subindex"
  fi

  cmd="kmindex merge -i \${index_location}/\${original_index}_${pu} -n pow_${pu}\${subindex} -m ${to_merge} -p \${index_location}/merged_index_${pu}\${subindex} -t 8"
  echo \$cmd
  \$cmd

  sync
  sleep 120 ## check md on local and blob. 

  touch merged_${pu}_${params.subindex}.txt