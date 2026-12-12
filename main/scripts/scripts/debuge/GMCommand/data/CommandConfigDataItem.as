package debuge.GMCommand.data
{
   import flash.utils.Dictionary;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class CommandConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_command:String;
      
      private var m_type:String;
      
      private var m_disc:String;
      
      private var m_title:String;
      
      private var m_needF5:Boolean;
      
      private var m_paramVec:Vector.<String>;
      
      public function CommandConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["ID"]);
         m_command = param1["Command"].toString();
         m_command = replaceSpecial(m_command);
         m_type = param1["Type"].toString();
         m_disc = param1["Discription"].toString();
         m_title = param1["Title"].toString();
         m_needF5 = int(param1["NeedF5"]) == 1;
         var _loc3_:Array = StringUtil.extractStringToArray(param1["ParamList"]);
         var _loc2_:Vector.<String> = new Vector.<String>();
         for each(var _loc4_:String in _loc3_)
         {
            _loc2_.push(_loc4_);
         }
         m_paramVec = _loc2_;
      }
      
      private function replaceSpecial(param1:String) : String
      {
         var _loc3_:Dictionary = new Dictionary();
         _loc3_["\'"] = "\"";
         for(var _loc2_:String in _loc3_)
         {
            param1 = StringUtil.replace(param1,_loc2_,_loc3_[_loc2_]);
         }
         return param1;
      }
      
      public function get paramVec() : Vector.<String>
      {
         return m_paramVec;
      }
      
      public function set paramVec(param1:Vector.<String>) : void
      {
         m_paramVec = param1;
      }
      
      public function get needF5() : Boolean
      {
         return m_needF5;
      }
      
      public function set needF5(param1:Boolean) : void
      {
         m_needF5 = param1;
      }
      
      public function get title() : String
      {
         return m_title;
      }
      
      public function set title(param1:String) : void
      {
         m_title = param1;
      }
      
      public function get disc() : String
      {
         return m_disc;
      }
      
      public function set disc(param1:String) : void
      {
         m_disc = param1;
      }
      
      public function get type() : String
      {
         return m_type;
      }
      
      public function set type(param1:String) : void
      {
         m_type = param1;
      }
      
      public function get command() : String
      {
         var _loc4_:int = int(DateManage.getInstance().getTime().fullYear);
         var _loc2_:int = int(DateManage.getInstance().getTime().date);
         var _loc5_:int = DateManage.getInstance().getTime().month + 1;
         var _loc3_:int = int(DateManage.getInstance().getCheckedTime().hoursUTC);
         var _loc7_:int = int(DateManage.getInstance().getCheckedTime().minutesUTC);
         var _loc6_:int = int(DateManage.getInstance().getCheckedTime().secondsUTC);
         return StringUtil.replace(m_command,"年/月/日 时:分:秒",StringUtil.format("{0}/{1}/{2} {3}:{4}:{5}",_loc4_,_loc5_,_loc2_,_loc3_,_loc7_,_loc6_));
      }
      
      public function set command(param1:String) : void
      {
         m_command = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

