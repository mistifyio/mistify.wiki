# MISTIFY CONTAINER APPROACH

The goal of this page is to outline the initial thoughts, musings, and strategies around implementing containers with Mistify.  The main aspects we're shooting for from our container technology are:

# Lightweight Containers
These can serve the "application service" container model rather than the process based container model.  If we start with the systemd-nspawn approach - [as discussed here](https://chimeracoder.github.io/docker-without-docker/#1) - we can build service level containers.  This does leave us with an incomplete picture of cgroup/namespace interaction, however, we believe that it is possible to list out those missing pieces. 

# Docker compatible
Also [outlined here](https://chimeracoder.github.io/docker-without-docker/#1), you can decompose a docker image into files that can be consumed by the systemd-nspawn approach.  This gives us the gateway to docker without being tied down by it.

# ZoL Integration 
Or at the very least there is an approach for moving containers around like moving snapshots around.

To solve this problem, we need some of the zfs bits from the [zfs roadmap](https://github.com/mistifyio/docs/wiki/ZFS-Roadmap), and introduce some zfs namespacing within the system to tie datasets to the containers we want to do above. This would give achieve our goal of integration with ZoL.

Currently systemd-nspawn supports the following namespaces:
mount, proc, IPC, and UTS. 
net support appears to be experimental. 
we need support for user (so processes inside the container can be unprivileged wrt the host
we would need to create a zfs namespace to do zfs delegation (this needs to happen everywhere) 

# FAQ 
A quick FAQ on some our initial throughs around containers in Mistify:

**Q: Why no just go all docker all the time?**
 
A: docker is still new and has some less than optimal facets.  By going the above route, we end up with a simpler system that also has more flexibility should things go wrong.

**Q: Why not just use libcontainer?**
 
A: Libcontainer has more namespace support baked into itself than systemd-nspawn, however support for that isn't as widespread, since Docker is the only consumer. We think we can fill in any of those missing gaps with systemd-nspawn route. 

**Q: What about rocket?**

A: there is a gap between rocket and zfs snapshots. If we can gin up some glue, we may be able to become rocket compatible.

# References
Some key links that have informed our initial thoughts

https://github.com/phusion/baseimage-docker#docker_single_process  

https://chimeracoder.github.io/docker-without-docker/#1  

https://github.com/dineshs-altiscale/docker/commit/104725d70a3bad8541a53dde8ddb72616dc96174  

https://docs.docker.com/articles/security/ 