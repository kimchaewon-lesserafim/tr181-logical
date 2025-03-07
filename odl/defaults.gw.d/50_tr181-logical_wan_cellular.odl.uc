{% let cellular_failover_count = 0 %}
{% for (let Interface in BD.Interfaces): if (Interface.Type == "cellular" && Interface.Failover == "true"): %}
{% cellular_failover_count++ %}
{% endif; endfor; %}

{% if (cellular_failover_count != 0): %}
%populate {
    object Logical.Interface {
        instance add (Alias = "wan-cellular", Name = "wan-cellular") {
            parameter 'Enable' = true;
            parameter 'LowerLayers' = "${ip_intf_failover}";
            parameter 'Tags' = "wan";
        }
    }
}
{% endif; %}
