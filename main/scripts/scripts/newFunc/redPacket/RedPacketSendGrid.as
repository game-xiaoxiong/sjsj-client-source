package newFunc.redPacket
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   
   public class RedPacketSendGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_txtGold:F_label;
      
      private var m_mcType:MovieClip;
      
      private var m_data:Object;
      
      public function RedPacketSendGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtName.textField.mouseEnabled = true;
         m_txtName.textField.selectable = false;
         m_txtName.textField.addEventListener("click",onShowOption);
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_txtGold = new F_label(m_content["fla_txtGold"]);
         m_mcType = m_content["fla_mcType"];
         m_mcType.gotoAndStop(1);
         this.m_content.visible = false;
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data && m_data.playerName != "")
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.playerId;
            _loc2_.name = m_data.playerName;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         m_data = param1;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         if(m_data.playerName != "")
         {
            this.m_txtName.htmlText = getPlayerLink(m_data.playerName);
            this.m_txtGold.text = m_data.luckGold;
         }
         else
         {
            this.m_txtName.text = "红包发放中";
            this.m_txtGold.text = "";
         }
         var _loc4_:Date = new Date(m_data.time * 1000);
         var _loc2_:int = _loc4_.getMonth() + 1;
         var _loc3_:int = _loc4_.getDate();
         var _loc5_:int = _loc4_.getHours();
         var _loc6_:int = _loc4_.getMinutes();
         this.m_txtTime.text = _loc2_ + "月" + _loc3_ + "日\n" + _loc5_ + ":" + _loc6_ + "发放";
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}

