package ui.godcatch
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class GodListViewItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_vecGrid:F_absGrid;
      
      private var m_vecTxt:F_label;
      
      private var m_btnAppraisal:F_button;
      
      private var m_isHasAppraisal:Boolean;
      
      private var m_txtTime:F_label;
      
      private var m_btnRaw:SimpleButton;
      
      public function GodListViewItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcItem = param1;
         m_iIndex = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         m_vecGrid = new F_absGrid(m_iIndex,m_mcItem["fla_mcGrid"]);
         m_vecTxt = new F_label(m_mcItem["fla_txtNum"]);
         m_vecTxt.text = "";
         if(m_mcItem.hasOwnProperty("fla_btnGetReward"))
         {
            m_btnRaw = m_mcItem["fla_btnGetReward"] as SimpleButton;
            m_btnAppraisal = new F_button(m_btnRaw);
            m_btnAppraisal.visible = false;
            m_txtTime = new F_label(m_mcItem["fla_txtTime"]);
            m_txtTime.text = "";
         }
      }
      
      public function onUpdateIcon() : void
      {
         var _loc1_:CatchGodData = null;
         var _loc2_:PropBaseData = null;
         if(m_vecGrid)
         {
            _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(GodCatchControl.instance.iSeletedSoulId);
            for each(var _loc3_:Array in _loc1_.Patch)
            {
               if(_loc3_[0] == m_iIndex + 2)
               {
                  _loc2_ = GameData.g_propList.getProp(_loc3_[1]);
                  _loc2_.curHeapNum = 1;
                  m_vecGrid.addOrUpdateIcon(_loc2_);
               }
            }
         }
      }
      
      public function updatePatchNum(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(m_vecTxt == null)
         {
            return;
         }
         m_isHasAppraisal = false;
         if(m_btnAppraisal)
         {
            m_btnAppraisal.visible = false;
            m_txtTime.text = "";
         }
         else
         {
            param1 = GodCatchControl.instance.arrCollecteGod;
         }
         m_vecTxt.text = "0%";
         var _loc4_:int = int(param1.length);
         if(_loc4_ < 1)
         {
            PromptControl.getInstance().debugText("这个没数据哦");
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            if(param1[_loc2_] as Array)
            {
               if(param1[_loc2_][0] == m_iIndex + 2)
               {
                  _loc3_ = param1[_loc2_][1] * 100 / 100;
                  if(m_btnAppraisal)
                  {
                     m_vecTxt.text = _loc3_ + "%";
                  }
                  else
                  {
                     m_vecTxt.text = param1[_loc2_][1] + "";
                  }
                  if(_loc3_ >= 100)
                  {
                     m_isHasAppraisal = true;
                     if(m_btnAppraisal)
                     {
                        m_txtTime.text = (int(_loc3_ / 100)).toString();
                        m_btnAppraisal.visible = true;
                     }
                     m_mcItem.addEventListener("click",onClick);
                  }
                  else
                  {
                     m_mcItem.removeEventListener("click",onClick);
                  }
               }
            }
            _loc2_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:Vector.<AppraisalGodData> = new Vector.<AppraisalGodData>();
         var _loc2_:AppraisalGodData = new AppraisalGodData();
         _loc2_.SoulId = GodCatchControl.instance.iSeletedSoulId;
         _loc2_.Quality = iIndex;
         _loc3_.push(_loc2_);
         GodCatchControl.instance.vecAppraisalData = _loc3_;
         GodCatchControl.instance.onOpenAppraisal();
      }
      
      public function get isHasAppraisal() : Boolean
      {
         return m_isHasAppraisal;
      }
      
      public function get iIndex() : int
      {
         return m_iIndex + 2;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_vecGrid)
         {
            m_vecGrid.render(param1);
         }
      }
   }
}

