# useful aws cli commands

aws ec2 describe-instances \
  --filters "Name=tag:Project,Values=$Project" \
  --filters "Name=tag:Environment,Values=$Environment" \
  --query "Reservations[].Instances[].{ID:InstanceId,Type:InstanceType,State:State.Name,AZ:Placement.AvailabilityZone,PrivateIP:PrivateIpAddress,PublicIP:PublicIpAddress,Name:Tags[?Key=='Name']|[0].Value}" \
  --output table
