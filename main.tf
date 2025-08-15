resource "aws_security_group" "allow_tls" {
    name = local.sg_name_final
    description = var.sg_description
    vpc_id = var.vpc_id

    #terraform block
    dynamic "ingress" {
        for_each = var.ingress_rules
        content{
            from_port = ingress.value["from_port"] #each.value[<each.key>] i.e, each value needs to be loaded here.
            to_port = ingress.value["to_port"]
            cidr_blocks = ingress.value["cidr_blocks"]
            protocol = ingress.value["protocol"]
        }

    }

    dynamic "egress" {
        for_each = var.outbound_rules
        content{
            from_port = egress.value["from_port"] #each.value[<each.key>] i.e, each value needs to be loaded here.
            to_port = egress.value["to_port"]
            cidr_blocks = egress.value["cidr_blocks"]
            protocol = egress.value["protocol"]
        }
    }
    tags = merge(
        var.common_tags,
        var.sg_tags,
    {
        Name = local.sg_name_final
    }
  )
}