package func.GeneralRanking
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.grid.F_absGrid;
   import utils.DateManage;
   
   public class GeneralRankingAnswerItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcRankNum:TextField;
      
      private var m_mcRankName:TextField;
      
      private var m_mcRankscore:TextField;
      
      private var m_mcReward:F_absGrid;
      
      private var m_arr:Array;
      
      public function GeneralRankingAnswerItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcRankNum = m_content["fla_mcRankNum"];
         m_mcRankName = m_content["fla_mcRankName"];
         m_mcRankscore = m_content["fla_mcRankScore"];
         m_mcReward = new F_absGrid(1,m_content["fla_mcReward"]);
         m_content.visible = false;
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
         m_mcRankName.htmlText = getPlayerLink(m_arr[2]);
         m_mcRankscore.text = m_arr[3].toString();
         var _loc3_:int = 0;
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc5_ > 1679241600)
         {
            switch(param2[0])
            {
               case 1:
                  _loc3_ = 18586;
                  break;
               case 2:
                  _loc3_ = 18587;
                  break;
               case 3:
                  _loc3_ = 18588;
                  break;
               default:
                  _loc3_ = 18589;
            }
         }
         else
         {
            switch(param2[0])
            {
               case 1:
                  _loc3_ = 18579;
                  break;
               case 2:
                  _loc3_ = 18580;
                  break;
               case 3:
                  _loc3_ = 18581;
                  break;
               default:
                  _loc3_ = 18582;
            }
         }
         var _loc4_:PropBaseData = GameData.g_propList.getProp(_loc3_);
         m_mcReward.addOrUpdateIcon(_loc4_);
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_arr)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_arr[1];
            _loc2_.name = m_arr[2];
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

