package ui.masterApprentice
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.ui.ChatMessageControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.ServerList;
   import data.friendData.FriendRoleData;
   import data.propData.PropBaseData;
   import event.FriendListEvent;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.evaluate.TeamEvaluateControl;
   import ui.prompt.PromptControl;
   import ui.social.relation.RelationData;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class MasterApprenticeCallback
   {
      
      public function MasterApprenticeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9085,receiveMasterApprenticeInfo);
         Gateway.register(9087,receiveDeclarationInfo);
         Gateway.register(9089,receiveChangeDeclaration);
         Gateway.register(9091,receiveDeclarationRelease);
         Gateway.register(9093,receiveTaskData);
         Gateway.register(9095,receiveRewardStateData);
         Gateway.register(9097,receiveGetRewardData);
         Gateway.register(9099,receiveMasterListData);
         Gateway.register(9103,receiveApprenticeListData);
         Gateway.register(9101,receiveMasterApprenticeApply);
         Gateway.register(9105,receiveApplyDataList);
         Gateway.register(9107,receiveApplyAction);
         Gateway.register(9113,receivePrestigeRewardData);
         Gateway.register(9109,receivePrestigeRewardExchange);
         Gateway.register(9111,receiveDissolveRelation);
         Gateway.register(9115,receiveDoGraduation);
         Gateway.register(9118,receiveRelationData);
         Gateway.register(9120,receiveSettingRelation);
         Gateway.register(9122,receiveMyRelationApplyList);
         Gateway.register(9124,receiveRelationApply);
         Gateway.register(9131,receiveRelationApplyDataList);
         Gateway.register(9126,receiveHandlerRelationApply);
         Gateway.register(9128,receiveSendFriendItem);
         Gateway.register(9165,receiveFriendNotesData);
         Gateway.register(9133,receiveTeamMemberRelation);
         Gateway.register(9136,receiveSetPriorMark);
         Gateway.register(9140,receiveRelationRewardData);
         Gateway.register(9142,receiveGetRelationReward);
         Gateway.register(3415,receiveSetDMsclosed);
         Gateway.register(3417,receiveDMsclosedMenu);
      }
      
      private static function receiveFriendNotesData(param1:ByteArray) : void
      {
         var _loc2_:FriendRoleData = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc5_:String = param1.readUTF();
         switch(_loc4_)
         {
            case 0:
               prompt("修改成功");
               _loc2_ = GameData.g_friendList.getValue(_loc5_);
               if(_loc2_)
               {
                  _loc2_.notes = _loc3_;
                  if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
                  {
                     Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
                  }
               }
               SocialControl.getInstance().closeEditPanel();
               break;
            case 1:
               prompt("备注不能为空");
               break;
            case 2:
               prompt("好友备注重复");
               break;
            case 3:
               prompt("对方不是好友");
               break;
            default:
               prompt("修改失败" + _loc4_);
         }
      }
      
      private static function receiveRelationRewardData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            SocialControl.getInstance().relationRewardData[_loc3_] = _loc3_;
            _loc4_++;
         }
      }
      
      private static function receiveGetRelationReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("领取成功");
               SocialControl.getInstance().relationRewardData[_loc3_] = _loc3_;
               SocialControl.getInstance().updateRelationRewardRed();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("GET_RELATION_REWARD_UPDATE",_loc3_));
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"getRelationReward");
               break;
            case 1:
               prompt("奖励已经领取");
               break;
            case 2:
               prompt("未达到领取条件");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveSetDMsclosed(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               ChatMessageControl.getInstance().updateDMsclosedState(_loc2_,_loc3_);
               MasterApprenticeSend.sendGetDMsclosedMenu();
               trace("修改私信设置成功:" + _loc2_ + ",状态:" + _loc3_);
               break;
            case 1:
               prompt("角色信息获取错误");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveDMsclosedMenu(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc5_ = param1.readUTF();
            _loc7_ = param1.readShort();
            _loc2_.push([_loc4_,_loc5_,_loc7_]);
            _loc6_++;
         }
         ChatMessageControl.getInstance().updateDMsclosedMenu(_loc2_);
         SocialControl.getInstance().updateDMsclosedMenu(_loc2_);
      }
      
      private static function receiveSetPriorMark(param1:ByteArray) : void
      {
         var _loc2_:RelationData = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("设置成功");
               _loc2_ = SocialControl.getInstance().relationData;
               _loc2_.priorMark = _loc3_;
               SocialControl.getInstance().updatePriorShowMark();
               break;
            case 1:
               prompt("当前已设置优先显示");
               break;
            case 2:
               prompt("还未建立该关系");
               break;
            default:
               prompt("设置失败" + _loc4_);
         }
      }
      
      private static function receiveTeamMemberRelation(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc3_:Array = null;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc8_ = {};
            _loc3_ = [];
            _loc10_ = param1.readInt();
            _loc8_.id = _loc10_;
            _loc6_ = param1.readInt();
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc4_ = param1.readInt();
               _loc11_ = param1.readInt();
               _loc3_.push([_loc4_,_loc11_]);
               _loc9_++;
            }
            _loc8_.list = _loc3_;
            _loc2_.push(_loc8_);
            _loc7_++;
         }
         if(!staticCFG.isHideScene())
         {
            TeamEvaluateControl.getInstance().refreshMemberRelationMark(_loc2_);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("TEAM_MEMBER_RELATION_UPDATE",_loc2_));
      }
      
      private static function readMasterApprectice(param1:MasterApprenticeData, param2:ByteArray) : void
      {
         param1.id = param2.readInt();
         param1.name = param2.readUTF();
         param1.online = param2.readInt();
         param1.status = param2.readInt();
         param1.sex = param2.readInt();
         param1.removeCount = param2.readInt();
      }
      
      private static function receiveMasterApprenticeInfo(param1:ByteArray) : void
      {
         var _loc3_:MasterApprenticeData = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         MasterApprenticeControl.getInstance().masterList = [];
         MasterApprenticeControl.getInstance().apprecticeList = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc3_ = new MasterApprenticeData();
            readMasterApprectice(_loc3_,param1);
            _loc3_.isNew = param1.readInt();
            MasterApprenticeControl.getInstance().apprecticeList.push(_loc3_);
            _loc8_++;
         }
         var _loc6_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc3_ = new MasterApprenticeData();
            readMasterApprectice(_loc3_,param1);
            MasterApprenticeControl.getInstance().masterList.push(_loc3_);
            _loc9_++;
         }
         MasterApprenticeControl.getInstance().identity = _loc2_;
         MasterApprenticeControl.getInstance().doAction = _loc4_;
         MasterApprenticeControl.getInstance().cdTime = _loc7_;
         SocialControl.getInstance().updateMasterApprenticeInfo();
      }
      
      private static function receiveDeclarationInfo(param1:ByteArray) : void
      {
         var _loc3_:String = param1.readUTF();
         var _loc2_:int = param1.readInt();
         MasterApprenticeControl.getInstance().declaration = _loc3_;
         MasterApprenticeControl.getInstance().isRelease = _loc2_;
         MasterApprenticeControl.getInstance().updateDeclarationInfo();
      }
      
      private static function receiveChangeDeclaration(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         switch(_loc2_)
         {
            case 0:
               prompt("修改成功");
               MasterApprenticeControl.getInstance().declaration = _loc3_;
               MasterApprenticeControl.getInstance().updateDeclarationInfo();
               MasterApprenticeControl.getInstance().closeEditPanel();
               break;
            case 1:
               prompt("宣言不能为空");
               break;
            case 2:
               prompt("宣言含有非法字符");
               break;
            default:
               prompt("修改失败" + _loc2_);
         }
      }
      
      private static function receiveDeclarationRelease(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               prompt("修改成功");
               MasterApprenticeControl.getInstance().isRelease = _loc2_;
               break;
            case 1:
               prompt("宣言不能为空");
               break;
            case 2:
               prompt("当前达不到收徒条件");
               break;
            case 3:
               prompt(" 已是此状态中");
               break;
            default:
               prompt("修改失败" + _loc3_);
         }
         MasterApprenticeControl.getInstance().updateDeclarationInfo();
      }
      
      private static function receiveTaskData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         MasterApprenticeControl.getInstance().taskList = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc6_ = param1.readInt();
            MasterApprenticeControl.getInstance().taskList.push([_loc2_,_loc7_,_loc6_]);
            _loc5_++;
         }
         MasterApprenticeControl.getInstance().totalProgress = _loc4_;
         SocialControl.getInstance().updateTasklist();
      }
      
      private static function receiveRewardStateData(param1:ByteArray) : void
      {
         MasterApprenticeControl.getInstance().getMasterReward = param1.readInt();
         MasterApprenticeControl.getInstance().getApprenticeReward = param1.readInt();
         MasterApprenticeControl.getInstance().getTitleReward = param1.readInt();
         SocialControl.getInstance().updateRewardState();
      }
      
      private static function receiveGetRewardData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("领取成功");
               switch(_loc3_ - 1)
               {
                  case 0:
                     MasterApprenticeControl.getInstance().getMasterReward = 2;
                     break;
                  case 1:
                     MasterApprenticeControl.getInstance().getApprenticeReward = 2;
                     break;
                  case 2:
                     MasterApprenticeControl.getInstance().getTitleReward = 1;
               }
               SocialControl.getInstance().updateRewardState();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc3_
               });
               ReportLogUtils.send(_loc2_,"getGraduationReward");
               break;
            case 1:
               prompt("未达到领取条件");
               break;
            case 2:
               prompt("已经领取过该奖励");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveMasterApprenticeApply(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               prompt("申请成功");
               break;
            case 1:
               prompt("未达到收徒条件");
               break;
            case 2:
               prompt("当前徒弟还未出师");
               break;
            case 3:
               prompt("收徒数目已达上限");
               break;
            case 4:
               prompt("当前已拜师");
               break;
            case 5:
               prompt("不满足拜师条件");
               break;
            case 6:
               prompt("请先收复城池");
               break;
            default:
               prompt("申请失败" + _loc3_);
         }
      }
      
      private static function receiveMasterListData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            parseListData(_loc2_,param1,1);
            _loc4_++;
         }
         MasterApprenticeControl.getInstance().updateMasterList(_loc2_);
      }
      
      private static function receiveApprenticeListData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            parseListData(_loc2_,param1);
            _loc4_++;
         }
         MasterApprenticeControl.getInstance().updateApprenticeList(_loc2_);
      }
      
      private static function parseListData(param1:Array, param2:ByteArray, param3:int = 0) : void
      {
         var _loc4_:MasterApprenticeData = new MasterApprenticeData();
         _loc4_.id = param2.readInt();
         _loc4_.name = param2.readUTF();
         _loc4_.campName = param2.readUTF();
         if(param3 == 1)
         {
            _loc4_.declaration = param2.readUTF();
         }
         _loc4_.gpStatus = param2.readInt();
         _loc4_.gpLvl = param2.readInt();
         _loc4_.sex = param2.readInt();
         if(param3 != 1)
         {
            _loc4_.isNew = param2.readInt();
         }
         param1.push(_loc4_);
      }
      
      private static function receiveApplyDataList(param1:ByteArray) : void
      {
         var _loc3_:MasterApprenticeApplyData = null;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = new MasterApprenticeApplyData();
            _loc3_.id = param1.readInt();
            _loc3_.name = param1.readUTF();
            _loc3_.campName = param1.readUTF();
            _loc3_.gpStatus = param1.readInt();
            _loc3_.gpLvl = param1.readInt();
            _loc3_.type = param1.readInt();
            _loc3_.sex = param1.readInt();
            _loc3_.isNew = param1.readInt();
            _loc2_.push(_loc3_);
            _loc5_++;
         }
         MasterApprenticeControl.getInstance().updateApplyList(_loc2_);
      }
      
      private static function receiveMyRelationApplyList(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = param1.readInt();
            _loc4_ = param1.readUTF();
            _loc5_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc2_.push([_loc7_,_loc4_,_loc5_,_loc8_]);
            _loc6_++;
         }
         SocialControl.getInstance().updateMyApplyRelationList(_loc2_);
      }
      
      private static function receiveApplyAction(param1:ByteArray) : void
      {
         var _loc7_:FriendRoleData = null;
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("操作成功");
               _loc7_ = GameData.g_friendList.getValue(_name);
               if(_loc7_)
               {
                  _loc7_.relationLv = _lvl;
                  _loc7_.relation = _relation;
                  _loc7_.masterOrApprentice = _master;
                  SocialControl.getInstance().updateRelationRewardRed();
                  if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
                  {
                     Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
                  }
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "friendId":_loc7_.id,
                     "friendName":_loc7_.name,
                     "relation":_relation,
                     "relationLvl":_lvl
                  });
                  ReportLogUtils.send(_loc2_,"friendRelation");
               }
               break;
            case 1:
               prompt("当前已收徒");
               break;
            case 2:
               prompt("达不到收徒条件");
               break;
            case 3:
               prompt("收徒数量已满");
               break;
            case 4:
               prompt("当前已拜师");
               break;
            case 5:
               prompt("不满足拜师条件");
               break;
            case 6:
               prompt("请先收复城池");
               break;
            case 7:
               prompt("关系不存在");
               break;
            default:
               prompt("操作失败" + _loc6_);
         }
      }
      
      private static function receivePrestigeRewardData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1.readInt();
         MasterApprenticeControl.getInstance().exchangeList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc5_ = param1.readInt();
            MasterApprenticeControl.getInstance().exchangeList[_loc3_] = _loc5_;
            _loc4_++;
         }
         MasterApprenticeControl.getInstance().updateExchangeList();
      }
      
      private static function receivePrestigeRewardExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("兑换成功");
               MasterApprenticeControl.getInstance().exchangeList[_loc4_] = _loc3_;
               MasterApprenticeControl.getInstance().updateExchangeList();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc4_,
                  "total":_loc3_
               });
               ReportLogUtils.send(_loc2_,"prestigeExchange");
               break;
            case 1:
               prompt("当前声望不足");
               break;
            case 2:
               prompt("兑换已达上限");
               break;
            case 3:
               prompt("背包已满 ");
               break;
            case 4:
               prompt("兑换商品不存在");
               break;
            default:
               prompt("兑换失败" + _loc5_);
         }
      }
      
      private static function receiveDissolveRelation(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("已发送解除关系申请");
               if(_loc5_ == 1)
               {
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "id":_loc4_,
                     "type":_loc3_
                  });
                  ReportLogUtils.send(_loc2_,"forceRemoveRelation");
               }
               break;
            case 1:
               prompt("关系不存在");
               break;
            default:
               prompt("解除关系失败" + _loc6_);
         }
      }
      
      private static function receiveRelationData(param1:ByteArray) : void
      {
         var _loc2_:RelationData = null;
         var _loc13_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:String = null;
         var _loc3_:int = 0;
         _loc8_ = 0;
         var _loc4_:int = 0;
         var _loc9_:int;
         switch(_loc9_ = param1.readInt())
         {
            case 0:
               _loc2_ = SocialControl.getInstance().relationData;
               _loc13_ = param1.readInt();
               _loc8_ = param1.readInt();
               _loc5_ = param1.readUTF();
               _loc6_ = param1.readInt();
               _loc10_ = param1.readInt();
               _loc11_ = param1.readInt();
               _loc2_.list = [];
               _loc7_ = 0;
               while(_loc7_ < _loc11_)
               {
                  _loc12_ = param1.readInt();
                  _loc14_ = param1.readUTF();
                  _loc3_ = param1.readInt();
                  _loc8_ = param1.readInt();
                  _loc2_.list.push([_loc12_,_loc14_,_loc3_,_loc8_]);
                  _loc7_++;
               }
               _loc4_ = param1.readInt();
               _loc2_.id = _loc13_;
               _loc2_.sex = _loc8_;
               _loc2_.name = _loc5_;
               _loc2_.allowFriend = _loc6_;
               _loc2_.allowStarnger = _loc10_;
               _loc2_.priorMark = _loc4_;
               SocialControl.getInstance().updateRelationPanel();
               break;
            case 1:
               prompt("当前无权限查看该玩家的关系谱");
               break;
            case 2:
               prompt("玩家已离线，无法查看");
         }
      }
      
      private static function receiveSettingRelation(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               if(_loc3_ == 1)
               {
                  SocialControl.getInstance().relationData.allowFriend = _loc2_;
               }
               else
               {
                  SocialControl.getInstance().relationData.allowStarnger = _loc2_;
               }
               prompt("设置成功");
               break;
            case 1:
               prompt("已设置为当前状态");
               break;
            default:
               prompt("设置失败" + _loc4_);
         }
      }
      
      private static function receiveDoGraduation(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("出师成功");
               MasterApprenticeControl.getInstance().getApprenticeReward = 1;
               MasterApprenticeSend.requestMasterApprenticeData();
               SocialControl.getInstance().updateRewardState();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"doGraduation");
               break;
            case 1:
               prompt("当前学分进度未满");
               break;
            case 2:
               prompt("已出师");
               break;
            case 3:
               prompt("身份不正确");
               break;
            default:
               prompt("出师失败" + _loc4_);
         }
      }
      
      private static function receiveRelationApply(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("申请成功，等待对方验证");
               SocialControl.getInstance().closeApplyRelationPanel();
               break;
            case 1:
               prompt("亲密度不足");
               break;
            case 2:
               prompt("已经建立关系");
               break;
            case 3:
               prompt("道具不足");
               break;
            case 4:
               prompt("该关系人数已达上限");
               break;
            case 5:
               prompt("同性别不能建立恋人关系");
               break;
            case 6:
               prompt("已发出申请，对方还未验证");
               break;
            case 7:
               prompt("亲密关系解除后等待24小时才能与同一好友建立关系");
               break;
            default:
               prompt("申请失败" + _loc4_);
         }
      }
      
      private static function receiveRelationApplyDataList(param1:ByteArray) : void
      {
         var _loc3_:MasterApprenticeApplyData = null;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = new MasterApprenticeApplyData();
            _loc3_.id = param1.readInt();
            _loc3_.name = param1.readUTF();
            _loc3_.campName = param1.readUTF();
            _loc3_.gpStatus = param1.readInt();
            _loc3_.gpLvl = param1.readInt();
            _loc3_.op_type = param1.readInt();
            _loc3_.type = param1.readInt();
            _loc3_.sex = param1.readInt();
            _loc2_.push(_loc3_);
            _loc5_++;
         }
         SocialControl.getInstance().relationApplyList = _loc2_;
         SocialControl.getInstance().updateApplyRed();
         SocialControl.getInstance().updateRelationApplyList(_loc2_);
      }
      
      private static function receiveHandlerRelationApply(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("操作成功");
               break;
            case 1:
               prompt("关系已建立");
               break;
            case 2:
               prompt("亲密度不足");
               break;
            case 3:
               prompt("请先收复城池");
               break;
            case 4:
               prompt("当前关系人数已达上限");
               break;
            case 5:
               prompt("解除关系后要24小时才能与同一好友建立关系");
               break;
            default:
               prompt("操作失败" + _loc6_);
         }
      }
      
      private static function receiveSendFriendItem(param1:ByteArray) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc5_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               _loc4_ = GameData.g_propList.getProp(_loc3_);
               prompt("你向【" + _loc5_ + "】赠送了" + _loc4_.name + "*" + _loc6_ + ",亲密度增加" + _loc9_ + "点");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "add":_loc9_,
                  "roleId":_loc7_,
                  "itemId":_loc3_,
                  "itemCount":_loc6_,
                  "friendName":_loc5_
               });
               ReportLogUtils.send(_loc2_,"useItemAddIntimacy");
               break;
            case 1:
               prompt("你不是对方好友");
               break;
            case 2:
               prompt("道具不足");
               break;
            case 3:
               prompt("亲密度已达上限");
               break;
            case 4:
               prompt("今日赠送次数已达上限");
               break;
            default:
               prompt("操作失败" + _loc8_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

