package func.areavote
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   
   public class AreaVoteRankingItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcRankNum:TextField;
      
      private var m_mcRankName:TextField;
      
      private var m_win15:TextField;
      
      private var m_win9:TextField;
      
      private var m_win7:TextField;
      
      private var m_arr:Array;
      
      public function AreaVoteRankingItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcRankNum = m_content["fla_txtRankng"];
         m_mcRankName = m_content["fla_txtName"];
         m_win15 = m_content["fla_winCounts0"];
         m_win9 = m_content["fla_winCounts1"];
         m_win7 = m_content["fla_winCounts2"];
      }
      
      public function updateData(param1:int, param2:Array) : void
      {
         if(param2 == null)
         {
            m_content.visible = false;
            return;
         }
         m_arr = param2;
         m_content.visible = true;
         m_mcRankName.mouseEnabled = true;
         m_mcRankName.selectable = false;
         m_mcRankName.addEventListener("click",onShow);
         m_mcRankNum.text = (param1 + 1).toString();
         m_mcRankName.htmlText = getPlayerLink(m_arr[1]);
         m_win7.htmlText = m_arr[2];
         m_win9.htmlText = m_arr[3];
         m_win15.htmlText = m_arr[4];
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_arr)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_arr[0];
            _loc2_.name = m_arr[1];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}

