package func.kingdom.ui.building
{
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.FarmData;
   import func.kingdom.data.KingdomDataControl;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.kingdom.KingdomSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import utils.SWFUtils;
   import wx.utils.StringUtil;
   
   public class FieldItem
   {
      
      private var m_content:MovieClip;
      
      private var m_icon:ResetBitmap;
      
      private var m_mcRestTime:MovieClip;
      
      private var m_textRestTime:F_label;
      
      private var m_mcGet:MovieClip;
      
      private var m_mcType:F_itemType;
      
      private var m_textOutput:F_label;
      
      private var m_mcInput:MovieClip;
      
      private var m_mcNotOpen:MovieClip;
      
      private var m_buildingId:int;
      
      private var m_index:int;
      
      private var m_data:Array;
      
      private var m_farmData:FarmData;
      
      private var m_isHavest:Boolean = false;
      
      private var m_cd:int;
      
      public function FieldItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_buildingId = param2;
         m_index = 1;
         initName();
      }
      
      private function initName() : void
      {
         m_icon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcIconHolder"] as MovieClip,m_icon);
         m_mcRestTime = m_content["fla_mcRestTime"] as MovieClip;
         m_textRestTime = new F_label(m_mcRestTime["fla_textRestTime"]);
         m_mcGet = m_content["fla_mcGet"] as MovieClip;
         m_mcType = new F_itemType(m_mcGet["fla_mcType"] as MovieClip);
         m_textOutput = new F_label(m_mcGet["fla_textOutput"]);
         m_mcInput = m_content["fla_mcInput"] as MovieClip;
         m_mcNotOpen = m_content["fla_mcNotOpen"] as MovieClip;
         if(m_buildingId == 3)
         {
            (m_mcInput["fla_btnStone"] as SimpleButton).visible = false;
            (m_mcInput["fla_btnMoonCake"] as SimpleButton).visible = false;
         }
         else if(m_buildingId == 2)
         {
            (m_mcInput["fla_btnFood"] as SimpleButton).visible = false;
            (m_mcInput["fla_btnMoonCake"] as SimpleButton).visible = false;
         }
         else if(m_buildingId == 101)
         {
            (m_mcInput["fla_btnStone"] as SimpleButton).visible = false;
            (m_mcInput["fla_btnFood"] as SimpleButton).visible = false;
         }
         (m_mcGet["fla_btnGet"] as SimpleButton).addEventListener("click",onGetItem);
         m_mcInput.addEventListener("click",onInputItem);
      }
      
      public function onGetItem(param1:MouseEvent) : void
      {
         this.requestRetrive();
      }
      
      public function onInputItem(param1:MouseEvent) : void
      {
         this.openChoosePanel();
      }
      
      private function openChoosePanel() : void
      {
         if(KingdomDataControl.getInstance().isFarmEnabled(this.m_buildingId,this.m_index))
         {
            KingdomModule.getInstance().openSeedChoosePanel(this.m_buildingId,this.m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("尚未开启");
         }
      }
      
      private function requestRetrive() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(this.m_farmData.time > DateManage.getInstance().getTime().time / 1000)
         {
            PromptControl.getInstance().autoDestroyText("还没有到收获的时间");
         }
         else if(m_farmData.isSuper)
         {
            playSuperMoonCake();
         }
         else if(checkWareFull())
         {
            _loc2_ = "爆仓啦！仓库有余量的时候再来收获吧！";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"爆仓啦",3);
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else
         {
            confirmRetrive();
         }
      }
      
      private function playSuperMoonCake() : void
      {
         KingdomModule.getInstance().playSuperMoonCake(confirmRetrive);
      }
      
      private function confirmRetrive() : void
      {
         KingdomSend.requestRetriveProduct(m_buildingId,this.m_index);
      }
      
      private function checkWareFull() : Boolean
      {
         if(m_buildingId == 101)
         {
            return false;
         }
         var _loc1_:int = int(m_farmData.outputArr[34]) + int(m_farmData.outputArr[33]);
         return KingdomDataControl.getInstance().checkWareWillFull(_loc1_);
      }
      
      public function update(param1:int) : void
      {
         var _loc4_:FarmData = null;
         var _loc9_:Point = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:FarmData = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         if(this.m_index == param1)
         {
            _loc4_ = this.m_farmData;
         }
         this.m_index = param1;
         var _loc5_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
         switch(this.m_buildingId)
         {
            case 3:
               m_data = _loc5_.getGridInfoByIndex(this.m_index);
               break;
            case 2:
               m_data = _loc5_.getGridInfoByIndex(this.m_index);
               break;
            case 101:
               m_data = _loc5_.getGridInfoByIndex(this.m_index);
               break;
            default:
               m_data = null;
         }
         m_farmData = null;
         m_mcRestTime.visible = false;
         m_mcGet.visible = false;
         m_mcInput.visible = false;
         m_mcNotOpen.visible = false;
         if(m_data)
         {
            this.m_icon.visible = true;
            m_farmData = KingdomDataControl.getInstance().getFarmDataByID(m_data[0]);
            if(m_farmData)
            {
               this.m_icon.getBitmapDataByStr(m_farmData.sourceImg);
               m_isHavest = false;
               m_mcRestTime.visible = true;
            }
            else if(int(m_data[0]) == 0)
            {
               m_data = null;
               if(_loc4_)
               {
                  if(!_loc4_.isSuper)
                  {
                     _loc9_ = this.m_content.localToGlobal(new Point(43,55));
                     _loc10_ = _loc4_.outputArr;
                     for(var _loc3_:String in _loc10_)
                     {
                        _loc7_ = int(_loc10_[int(_loc3_)]);
                        RewardBubbleControl.getInstance().addBubble(int(_loc3_),_loc7_,_loc9_);
                     }
                  }
                  else
                  {
                     _loc8_ = KingdomDataControl.getInstance().getFarmDataByID(_loc4_.id - 1000);
                     _loc2_ = _loc8_.outputArr;
                     _loc10_ = _loc4_.outputArr;
                     for(_loc3_ in _loc10_)
                     {
                        _loc7_ = int(_loc10_[int(_loc3_)]);
                        _loc6_ = int(_loc2_[int(_loc3_)]);
                        if(_loc6_ > 0)
                        {
                           while(_loc7_ > 0)
                           {
                              _loc9_ = new Point(559 + Math.random() * 100,185 + Math.random() * 80);
                              if(_loc7_ > _loc6_)
                              {
                                 RewardBubbleControl.getInstance().addBubble(int(_loc3_),_loc6_,_loc9_);
                              }
                              else
                              {
                                 RewardBubbleControl.getInstance().addBubble(int(_loc3_),_loc7_,_loc9_);
                              }
                              _loc7_ -= _loc6_;
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               PromptControl.getInstance().debugText("不存在:" + m_data[0]);
               this.m_textRestTime.text = "不存在:" + m_data[0];
               m_mcRestTime.visible = true;
            }
         }
         if(!m_data)
         {
            this.m_icon.visible = false;
            if(KingdomDataControl.getInstance().isFarmEnabled(this.m_buildingId,this.m_index))
            {
               this.m_mcInput.visible = true;
            }
            else
            {
               m_mcNotOpen.visible = true;
            }
         }
         this.refresh(1000);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:FarmData = null;
         m_cd += param1;
         if(m_cd < 1000)
         {
            return;
         }
         m_cd %= 1000;
         if(this.m_data && this.m_farmData)
         {
            _loc2_ = DateManage.getInstance().getTime().time / 1000;
            if(this.m_data[1] > _loc2_)
            {
               this.showHavestImage(false);
               this.m_textRestTime.text = StringUtil.formToTimeString(this.m_data[1] - _loc2_);
               this.m_mcGet.visible = false;
               m_mcRestTime.visible = true;
            }
            else
            {
               this.showHavestImage(true);
               this.m_mcGet.visible = true;
               if(int(m_farmData.outputArr[33]) > 0)
               {
                  m_mcType.setType(33);
                  m_textOutput.text = "x" + int(m_farmData.outputArr[33]);
               }
               else if(int(m_farmData.outputArr[34]) > 0)
               {
                  m_mcType.setType(34);
                  m_textOutput.text = "x" + int(m_farmData.outputArr[34]).toString();
               }
               else if(int(m_farmData.outputArr[30048]) > 0)
               {
                  m_mcType.setType(30048);
                  if(m_farmData.isSuper)
                  {
                     _loc3_ = KingdomDataControl.getInstance().getFarmDataByID(m_farmData.id - 1000);
                     m_textOutput.text = "x" + int(_loc3_.outputArr[30048]).toString();
                  }
                  else
                  {
                     m_textOutput.text = "x" + int(m_farmData.outputArr[30048]).toString();
                  }
               }
               m_mcRestTime.visible = false;
            }
         }
      }
      
      private function showHavestImage(param1:Boolean) : void
      {
         if(this.m_isHavest != param1)
         {
            this.m_isHavest = param1;
            if(m_farmData)
            {
               if(this.m_isHavest)
               {
                  this.m_icon.getBitmapDataByStr(m_farmData.havestImg);
               }
               else
               {
                  this.m_icon.getBitmapDataByStr(m_farmData.sourceImg);
               }
            }
         }
      }
   }
}

