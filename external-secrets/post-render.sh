#!/bin/sh
#
# post-render.sh
#
# Remove version v1beta1 from the SecretStores CRD, because it's causing 
# problems in KLAB, due to support for that version having been removed from
# the executable.
# --------------------------------------------------------------------------

yq eval 'if .kind == "CustomResourceDefinition" and .metadata.name == "secretstores.external-secrets.io" 
       then .spec.versions |= map(select(.name != "v1beta1")) 
       else . end' -

