package func.barracks.godCamp.ui
{
   import control.ui.SocialControl;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import func.barracks.invite.BarracksInviteModule;
   import func.barracks.protocal.GodCampSend;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class GodCampFuncBtn extends CommonSubUI
   {
      
      private var m_btn:SimpleButton;
      
      private var m_func:int;
      
      private var m_paramArr:Array;
      
      public function GodCampFuncBtn(param1:SimpleButton, param2:int, param3:UIComponent = null)
      {
         m_btn = param1;
         m_func = param2;
         if(m_btn)
         {
            m_btn.addEventListener("click",onFuncBtnClick);
         }
         m_content = new MovieClip();
         SWFUtils.replaceDisplayObject(m_btn,m_content);
         m_btn.x = 0;
         m_btn.y = 0;
         m_content.addChild(m_btn);
         super(m_content,param3,0);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         m_btn.visible = param1;
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         var _loc2_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         var _loc4_:int = _loc2_.myMemberData.memberType;
         var _loc3_:int = int(m_func >= 100 ? m_func - 100 : m_func);
         if(GodCampFuncCfg.checkHaveRight(_loc4_ - 1,_loc3_))
         {
            if(_loc3_ == 12 || _loc3_ == 6)
            {
               _loc1_ = int(m_paramArr[0].id);
               visible = GodCampFuncCfg.checkHaveRight(_loc4_ - 1,_loc3_,_loc1_);
            }
            else if(_loc3_ == 16)
            {
               visible = GodCampControl.getInstance().godCampFuncData.dismissTime != 0;
            }
            else if(_loc3_ == 15)
            {
               visible = GodCampControl.getInstance().godCampFuncData.dismissTime == 0;
            }
            else
            {
               visible = true;
            }
         }
         else
         {
            visible = false;
         }
      }
      
      public function updateParamArr(... rest) : void
      {
         var _loc2_:int = 0;
         m_paramArr = [];
         _loc2_ = 0;
         while(_loc2_ < rest.length)
         {
            m_paramArr[_loc2_] = rest[_loc2_];
            _loc2_++;
         }
      }
      
      protected function onFuncBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         var _loc4_:int = _loc2_.myMemberData.memberType;
         var _loc3_:int = int(m_func > 100 ? m_func - 100 : m_func);
         if(GodCampFuncCfg.checkHaveRight(_loc4_ - 1,_loc3_))
         {
            doByFuncAndParams();
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有权限进行此操作");
         }
      }
      
      private function doByFuncAndParams() : void
      {
         var _godcampData:GodCampBuildingData;
         var _nowTime:int;
         var _waitTime1:String;
         var _changeName:String;
         var _waitTime:String;
         var _levelUpType:int;
         var _barrackId:int;
         var _waitTime2:String;
         var k:int;
         var findId:*;
         var _noticeInter:String;
         var _noticeOuter:String;
         var _pid:int;
         var _godCampLevelType:int;
         var j:int;
         var _txt:CommonInputText;
         var _searchPanel:GodCampSearchPanel;
         var _canBarrackId:int;
         var i:int;
         var _uiIndex1:int;
         var _uiIndex2:int;
         var _role:PlayerData;
         PromptControl.getInstance().debugText("即将进行操作 " + GodCampFuncCfg.getFuncName(m_func) + " ");
         _godcampData = GodCampControl.getInstance().godCampFuncData;
         switch(m_func)
         {
            case 19:
               GodCampControl.getInstance().createGodCamp(m_paramArr);
               break;
            case 0:
               _changeName = (m_paramArr[0] as CommonInputText).getContentStr();
               GodCampControl.getInstance().requestChangeName(_changeName,m_paramArr);
               break;
            case 119:
               _nowTime = DateManage.getInstance().getTime().time / 1000;
               if(_nowTime - _godcampData.myMemberData.quitTime < 86400)
               {
                  _waitTime1 = CommonUtils.getChangeTimeFormat(_godcampData.myMemberData.quitTime + 86400 - _nowTime,2);
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("你不久前退出神军营，需要等待冷却时间" + _waitTime1);
               }
               else
               {
                  GodCampControl.getInstance().openGodCampPanel("Create");
               }
               break;
            case 120:
               _nowTime = DateManage.getInstance().getTime().time / 1000;
               if(_nowTime - _godcampData.myMemberData.quitTime < 86400)
               {
                  _waitTime = CommonUtils.getChangeTimeFormat(_godcampData.myMemberData.quitTime + 86400 - _nowTime,2);
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("你不久前退出神军营，需要等待冷却时间" + _waitTime);
               }
               else
               {
                  GodCampControl.getInstance().openGodCampPanel("Search");
               }
               break;
            case 101:
               _levelUpType = int(m_paramArr[0]);
               GodCampControl.getInstance().openLevelUpPanel(_levelUpType);
               break;
            case 100:
               GodCampControl.getInstance().openGodCampPanel("ChangeName");
               break;
            case 102:
               BarracksInviteModule.getInstance().openPanel();
               break;
            case 103:
               GodCampControl.getInstance().openGodCampPanel("Donate");
               break;
            case 18:
               findId = function(param1:Object, param2:int, param3:Array):Boolean
               {
                  if(param1["id"] == _barrackId)
                  {
                     return true;
                  }
                  return false;
               };
               _barrackId = int(m_paramArr[0]);
               if(_godcampData.applicantGodCampIdArr.length >= 5)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("你申请的军营数达到上限,请点击\"申请列表\"查看");
                  return;
               }
               _nowTime = DateManage.getInstance().getTime().time / 1000;
               if(_nowTime - _godcampData.myMemberData.quitTime < 86400)
               {
                  _waitTime2 = CommonUtils.getChangeTimeFormat(_godcampData.myMemberData.quitTime + 86400 - _nowTime,2);
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("你不久前退出神军营，需要等待冷却时间" + _waitTime2);
                  return;
               }
               k = 0;
               while(k < _godcampData.applicantGodCampIdArr.length)
               {
                  if(_godcampData.applicantGodCampIdArr[k]["id"] == _barrackId)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("已申请,请耐心等待");
                     return;
                  }
                  k = k + 1;
               }
               GodCampSend.request_applicant_join_barracks(_barrackId);
               break;
            case 10:
               _noticeInter = (m_paramArr[0] as CommonInputText).getContentStr();
               _noticeOuter = (m_paramArr[1] as CommonInputText).getContentStr();
               GodCampControl.getInstance().getGodCampPanel("Announcement").hide();
               GodCampSend.request_update_barracks_notice(_noticeOuter,_noticeInter);
               break;
            case 110:
               GodCampControl.getInstance().openGodCampPanel("Announcement");
               break;
            case 6:
               _pid = int(m_paramArr[0].id);
               GodCampSend.requestKickSoldier(_pid);
               break;
            case 111:
               GodCampControl.getInstance().requestRemote();
               GodCampControl.getInstance().openGodCampPanel("Verify");
               break;
            case 1:
               _godCampLevelType = int(m_paramArr[0]);
               GodCampControl.getInstance().requestLevelUp(_godCampLevelType);
               break;
            case 3:
               GodCampControl.getInstance().requestDonate(m_paramArr);
               break;
            case 17:
               j = 0;
               while(j < _godcampData.applicantPlayerVec.length)
               {
                  GodCampSend.request_handle_barracks_applicant(_godcampData.applicantPlayerVec[j].playerData.id,0);
                  j = j + 1;
               }
               break;
            case 7:
               m_btn.visible = false;
               SocialControl.tryToAddAFriend(m_paramArr[0]);
               break;
            case 20:
               _txt = m_paramArr[0] as CommonInputText;
               _searchPanel = m_paramArr[1];
               if(_txt.getContentStr() == "")
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("请输入精确的军营名字");
                  _txt.getFocus();
                  return;
               }
               _searchPanel.cdTime = 10000;
               GodCampControl.getInstance().requestSearch(_txt.getContentStr());
               break;
            case 51:
               _canBarrackId = int(m_paramArr[0]);
               i = 0;
               while(i < _godcampData.applicantGodCampIdArr.length)
               {
                  if(_godcampData.applicantGodCampIdArr[i]["id"] == _canBarrackId)
                  {
                     _godcampData.applicantGodCampIdArr.splice(i,1);
                     break;
                  }
                  i = i + 1;
               }
               GodCampControl.getInstance().updateGodCampPanel("Search",12);
               GodCampSend.request_cancel_applicant_barracks(_canBarrackId);
               break;
            case 14:
               GodCampControl.getInstance().quit();
               break;
            case GodCampFuncCfg.FUNC_MISSION_TAKE:
               _uiIndex1 = int(m_paramArr[0]);
               GodCampSend.request_take_barracks_misssion(_uiIndex1);
               break;
            case 4:
               _uiIndex2 = int(m_paramArr[0]);
               GodCampControl.getInstance().requestMissionReward(_uiIndex2);
               break;
            case 15:
               GodCampControl.getInstance().requestDismiss();
               break;
            case 5:
               GodCampControl.getInstance().refreshMission();
               break;
            case 112:
               _role = m_paramArr[0];
               GodCampControl.getInstance().alterPosPanel(_role);
               break;
            case 12:
               GodCampControl.getInstance().alterPos(m_paramArr);
               break;
            case 16:
               GodCampSend.request_dismiss_barracks(1);
               break;
            case 21:
               GodCampControl.getInstance().requestBlessCharge(m_paramArr[0]);
               break;
            case 53:
               GodCampControl.getInstance().requestBlessPray(m_paramArr[0]);
               break;
            case 123:
               GodCampControl.getInstance().openGodCampPanel("SetIcon");
               break;
            case 23:
               GodCampControl.getInstance().requestSetIcon(m_paramArr);
               break;
            default:
               PromptControl.getInstance().debugText("未处理的按钮操作");
         }
      }
   }
}

