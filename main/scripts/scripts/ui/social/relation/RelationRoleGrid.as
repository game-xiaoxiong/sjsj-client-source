package ui.social.relation
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class RelationRoleGrid extends F_displayPlugin
   {
      
      private var m_frame:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_nic:F_label;
      
      private var m_relation:int;
      
      private var m_index:int;
      
      private var m_data:Array;
      
      private var m_clickCallBack:Function;
      
      public function RelationRoleGrid(param1:MovieClip, param2:int, param3:int)
      {
         super(param1);
         m_frame = param1;
         this.m_relation = param2;
         this.m_index = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_nic = new F_label(m_frame["fla_txtName"]);
         m_nic.textField.mouseEnabled = true;
         m_nic.textField.selectable = false;
         m_nic.textField.addEventListener("click",onShowClick);
         m_mcHead = m_frame["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         initListerner();
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[0];
            _loc2_.name = m_data[1];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = param1[_loc3_];
            if(_loc5_[2] == this.m_relation)
            {
               _loc2_.push(_loc5_);
            }
            _loc3_++;
         }
         var _loc4_:Array = _loc2_[this.m_index];
         if(_loc4_)
         {
            m_data = _loc4_;
            this.m_mcHead.gotoAndStop(_loc4_[3]);
            m_nic.htmlText = getPlayerLink(_loc4_[1]);
            this.m_mcHead.visible = true;
            this.m_nic.visible = true;
         }
         else
         {
            this.m_mcHead.visible = false;
            this.m_nic.visible = false;
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         if(this.m_relation == 4)
         {
            return "<a href=\"event:0,\"><font color=\'#ffffff\'>" + param1 + "" + "</font>" + "</a>";
         }
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      private function initListerner() : void
      {
      }
      
      private function removeListerner() : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

