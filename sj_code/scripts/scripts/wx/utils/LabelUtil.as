package wx.utils
{
   import wx.core.*;
   
   public class LabelUtil
   {
      
      public function LabelUtil()
      {
         super();
      }
      
      public static function itemToLabel(param1:Object, param2:ILabel) : String
      {
         var _arg1:Object = param1;
         var _arg2:ILabel = param2;
         var data:* = _arg1;
         var source:* = _arg2;
         if(data == null)
         {
            return " ";
         }
         if(source.labelFunction != null)
         {
            return source.labelFunction(data);
         }
         if(data is XML)
         {
            try
            {
               if(data[source.labelField].length() != 0)
               {
                  data = data[source.labelField];
               }
            }
            catch(e:Error)
            {
            }
         }
         else if(data is Object)
         {
            try
            {
               if(data[source.labelField] != null)
               {
                  data = data[source.labelField];
               }
            }
            catch(e:Error)
            {
            }
         }
         if(data is String)
         {
            return String(data);
         }
         try
         {
            return data.toString();
         }
         catch(e:Error)
         {
         }
         return " ";
      }
   }
}

