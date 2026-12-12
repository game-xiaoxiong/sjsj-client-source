package utils
{
   import flash.net.*;
   import flash.utils.*;
   
   public class FCopyObj
   {
      
      private static const PACKAGE_STR:String = "com.youxigu.utils.FCopyObj";
      
      public function FCopyObj()
      {
         super();
      }
      
      public static function clone(param1:*) : *
      {
         var t_byteArray:*;
         var _arg1:* = param1;
         var t_aliasClass:* = null;
         var _obj:* = _arg1;
         var t_classDefinition:* = Object(_obj).constructor as Class;
         var t_className:* = getQualifiedClassName(_obj);
         try
         {
            t_aliasClass = getClassByAlias(t_className);
         }
         catch(err:Error)
         {
         }
         if(!t_aliasClass)
         {
            registerClassAlias(t_className,t_classDefinition);
         }
         else if(t_aliasClass != t_classDefinition)
         {
            registerClassAlias(t_className + ":/:" + t_className,t_classDefinition);
         }
         t_byteArray = new ByteArray();
         t_byteArray.writeObject(_obj);
         t_byteArray.writeInt(0);
         t_byteArray.position = 0;
         return t_byteArray.readObject();
      }
      
      public static function cloneDic(param1:Dictionary) : Dictionary
      {
         var _loc2_:* = undefined;
         var _loc3_:Dictionary = new Dictionary();
         for(_loc2_ in param1)
         {
            _loc3_[_loc2_] = param1[_loc2_];
         }
         return _loc3_;
      }
   }
}

