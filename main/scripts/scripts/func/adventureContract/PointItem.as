package func.adventureContract
{
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class PointItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_txtScore:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_redPoint:MovieClip;
      
      private var m_stateVec:Vector.<MovieClip>;
      
      private var m_data:Object;
      
      private var m_pd:PropBaseData;
      
      private var m_pd1:PropBaseData;
      
      private var m_progress:int;
      
      private var m_rewardType:int = 0;
      
      public function PointItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_txtScore = new F_label(m_content["fla_textScore"] as TextField);
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"] as MovieClip);
         m_grid.addEventListener("click",onSelect);
         m_stateVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_stateVec.push(m_content["fla_mcState" + _loc1_]);
            m_stateVec[_loc1_].gotoAndStop(1);
            m_stateVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_stateVec[0].visible = true;
         m_redPoint = m_content["fla_mcRedPoint"];
         m_redPoint.visible = false;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         AdventureContractSend.requestReward(m_index);
         AdventureContractControl.getInstance().setPointIndex(m_index);
      }
      
      public function update(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         m_data = param1;
         m_mcHad.visible = false;
         this.updateEff(false);
         var _loc3_:Array = AdventureContractControl.getInstance().m_rewardList;
         if(_loc3_ != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               if(m_index == _loc3_[_loc5_][0])
               {
                  m_mcHad.visible = true;
                  this.updateEff(true);
                  m_rewardType = _loc3_[_loc5_][1];
               }
               _loc5_++;
            }
         }
         m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
         if(param1 != null)
         {
            _loc2_ = CommonUtils.readRewardArrFromXML(param1["Reward"]);
            _loc6_ = _loc2_[0];
            m_grid.addOrUpdateIcon(_loc6_);
            m_progress = int(param1["Value"]);
            m_txtScore.text = m_progress;
            if(param1["Reward2"] != "")
            {
               _loc7_ = CommonUtils.readRewardArrFromXML(param1["Reward2"]);
               _loc4_ = int(String(param1["Reward"]).split(",")[2]);
               m_pd = DataBackpackControl.getInstance().getPropDataByItemIdandType(_loc6_.id,3);
               m_pd1 = DataBackpackControl.getInstance().getPropDataByItemIdandType1(_loc6_.id,3);
               if(m_pd != null || m_pd1 != null)
               {
                  if(m_rewardType != 1)
                  {
                     m_grid.addOrUpdateIcon(_loc7_[0]);
                  }
               }
               if(m_pd == null && m_pd1 == null && m_rewardType == 2)
               {
                  m_grid.addOrUpdateIcon(_loc7_[0]);
               }
            }
            if(AdventureContractControl.getInstance().m_score >= m_progress)
            {
               m_grid.content.filters = null;
            }
         }
      }
      
      private function updateEff(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         m_redPoint.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_stateVec[_loc2_].gotoAndStop(1);
            m_stateVec[_loc2_].visible = false;
            _loc2_++;
         }
         if(AdventureContractControl.getInstance().m_score >= m_progress)
         {
            if(param1)
            {
               m_stateVec[1].visible = true;
               if(m_data["Reward2"] != "")
               {
                  m_stateVec[1].gotoAndStop(2);
               }
               else
               {
                  m_stateVec[1].gotoAndStop(1);
               }
            }
            else
            {
               m_stateVec[2].visible = true;
               if(m_data["Reward2"] != "")
               {
                  m_stateVec[2].gotoAndStop(2);
               }
               else
               {
                  m_stateVec[2].gotoAndStop(1);
               }
               m_redPoint.visible = true;
            }
         }
         else
         {
            m_stateVec[0].visible = true;
            if(m_data["Reward2"] != "")
            {
               m_stateVec[0].gotoAndStop(2);
            }
            else
            {
               m_stateVec[0].gotoAndStop(1);
            }
         }
      }
   }
}

