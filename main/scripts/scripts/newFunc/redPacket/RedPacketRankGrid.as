package newFunc.redPacket
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   
   public class RedPacketRankGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_txtGold:F_label;
      
      private var m_mcRank:MovieClip;
      
      private var m_data:Object;
      
      public function RedPacketRankGrid(param1:int, param2:MovieClip)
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
         m_txtCount = new F_label(m_content["fla_txtCount"]);
         m_txtCount.visible = false;
         m_txtGold = new F_label(m_content["fla_txtGold"]);
         m_mcRank = m_content["fla_mcRank"];
         m_mcRank.gotoAndStop(this.m_index);
         this.m_content.visible = false;
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.id;
            _loc2_.name = m_data.name;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         this.m_txtName.htmlText = getPlayerLink(param1.name);
         this.m_txtCount.text = param1.count.toString();
         this.m_txtGold.text = param1.gold.toString();
         m_content.visible = true;
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}

