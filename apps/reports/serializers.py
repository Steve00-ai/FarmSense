from rest_framework import serializers
from .models import ImageReport

class ImageReportSerializer(serializers.ModelSerializer):
    image_url = serializers.SerializerMethodField()
    user_username = serializers.SerializerMethodField()
    crop_name = serializers.SerializerMethodField()
    
    class Meta:
        model = ImageReport
        fields = ('id','user','user_username','farm_name','crop','crop_name','image','image_url','predicted_label','confidence','confirmed_label','created_at')
        read_only_fields = ('predicted_label','confidence','created_at')
    
    def get_image_url(self, obj):
        if obj.image:
            request = self.context.get('request')
            if request:
                return request.build_absolute_uri(obj.image.url)
            return obj.image.url
        return None
    
    def get_user_username(self, obj):
        if obj.user:
            return obj.user.username
        return None
    
    def get_crop_name(self, obj):
        if obj.crop:
            return obj.crop.name
        return None
