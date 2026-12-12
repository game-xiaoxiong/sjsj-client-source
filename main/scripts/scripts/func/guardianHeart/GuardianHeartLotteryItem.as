package func.guardianHeart
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class GuardianHeartLotteryItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_txtDesc:TextField;
      
      private var m_grid:F_absGrid;
      
      private var COUNT:Array = [];
      
      private var m_currentQiYuanCount:int = 0;
      
      public function GuardianHeartLotteryItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtDesc = m_content["fla_txtDesc"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_btnGet = m_content["fla_btnGet"];
         m_btnGet.addEventListener("click",onBtnClick1);
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      public function update() : void
      {
         var _loc5_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Object = GuardianHeartControl.getInstance().getExchangeData();
         m_currentQiYuanCount = GuardianHeartControl.getInstance().m_totalLotteryCount;
         if(_loc1_ != null)
         {
            _loc5_ = StringUtil.extractStringToArrayInArray(_loc1_["ProR" + m_index]);
            _loc4_ = GameData.g_propList.getProp(_loc5_[0][0]);
            _loc4_.curHeapNum = _loc5_[0][1];
            m_grid.addOrUpdateIcon(_loc4_);
            COUNT = String(_loc1_["ProArr"]).split(",");
            m_txtDesc.text = "祈愿" + m_currentQiYuanCount + "/" + COUNT[m_index - 1] + "次可许愿";
            if(m_currentQiYuanCount >= int(COUNT[m_index - 1]))
            {
               m_btnGet.filters = null;
            }
            else
            {
               m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_btnGet.visible = true;
            m_mcHad.visible = false;
            _loc2_ = GuardianHeartControl.getInstance().m_exchangeReward;
            if(_loc2_ != null)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  if(_loc2_[_loc3_] == m_index)
                  {
                     m_btnGet.visible = false;
                     m_mcHad.visible = true;
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      private function onBtnClick1(param1:MouseEvent) : void
      {
         if(m_currentQiYuanCount >= int(COUNT[m_index - 1]))
         {
            GuardianHeartSend.requestExchangeReward(m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("累计祈愿次数不足");
         }
      }
   }
}

