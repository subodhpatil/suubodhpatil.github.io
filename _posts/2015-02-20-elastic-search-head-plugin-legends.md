---
title: "Elastic search head plugin legends"
date: 2015-02-20 12:00:00 +0530
omit_modified_date: true
categories: [Historical Technical Articles]
tags: [elasticsearch, monitoring]
description: "A historical guide to Elasticsearch 1.4.2 node symbols."
---

*Originally published February 20, 2015 on [WordPress](https://subodhpatil.wordpress.com/2015/02/20/elastic-search-head-plugin-legends/). Preserved for historical reference; this describes Elasticsearch 1.4.2 and its old plugins.*

When using the head plugin with an Elasticsearch cluster, it can be difficult to identify whether a node is a master node, data node, both, or a client node. The head and cat plugins use symbols to distinguish them. Assume a three-node Elasticsearch cluster.

The Elasticsearch 1.4.2 YAML configuration allowed the following combinations:

```yaml
# Eligible as master and stores data (defaults)
node.master: true
node.data: true

# Workhorse: data only
node.master: false
node.data: true

# Coordinator: master only
node.master: true
node.data: false

# Search load balancer: neither master nor data
node.master: false
node.data: false
```

| Head plugin symbol | Cat plugin symbol | Description |
| --- | --- | --- |
| Empty circle | `m` | Master-eligible, not a data node |
| Filled circle | `-` | Data node only |
| Empty circle | `-` | Neither master nor data node |
| Filled circle | `m` | Both master-eligible and data node; the default |
| Filled star | `*` | Active master node; the original article describes it as acting as a data node without a specific configured type |

When a node acts only as master, the original article observed unassigned shards in its sample screen. A data-only node holds assigned data and can serve it. A node that is neither master nor data can act as a search load balancer, querying data nodes in the cluster. A node that is both master and data can serve data as well.

For a cluster at `http://myes.cloudapp.net:9200`, the example plugin URLs were:

- Head: `http://myes.cloudapp.net:9200/_plugin/head/`
- Cat: `http://myes.cloudapp.net:9200/_cat/nodes?v&h=id,host,ip,port,v,m,ram.max,ram.percent,heap.max,heap.percent,search.query_time,uptime`

This was intended as a quick overview of the legends, not a recommendation for optimal node settings. See the [original article](https://subodhpatil.wordpress.com/2015/02/20/elastic-search-head-plugin-legends/) for its wording and screenshots.
