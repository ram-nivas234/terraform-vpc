resource "aws_security_group" "eks_nodes" {
  name        = "manual-mode-nodes-sg"
  description = "Security group for EKS worker nodes"
  vpc_id      = module.vpc.vpc_id

  # Allow all node-to-node communication
  ingress {
    description = "Allow all internal traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  # Allow worker nodes to talk to the cluster control plane
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "manual-mode-nodes-sg"

    # 🔹 Required for Karpenter to auto-discover this SG
    "karpenter.sh/discovery/manual-mode" = ""
  }
}
