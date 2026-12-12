package ui.evaluate
{
   import Loading.LoadingConf;
   import cfg.staticCFG;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import ui.social.relation.TeamMemberRelationGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class TeamEvaluatePlayerItem
   {
      
      private static const MONSTER_DAMAGE:int = 1;
      
      private static const BOSS_DAMAGE:int = 2;
      
      private static const HIT_COUNT:int = 3;
      
      private static const MVP_SHOW:int = 4;
      
      private static const ENERGY:int = 5;
      
      private static const TIME_ARR:Array = [400,400,400,400,100,500];
      
      private static const SPEED_ARR:Array = [60,2000,2000,2,100,20];
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcPlayerHeadHolder:MovieClip;
      
      private var m_mcMonsterDamage:MovieClip;
      
      private var m_mcBossDamage:MovieClip;
      
      private var m_textDoubleHit:F_label;
      
      private var m_textBossDamage:F_label;
      
      private var m_textMonsterDamage:F_label;
      
      private var m_textEnergy:F_label;
      
      private var m_mcGetEnergy:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_mcMVP:MovieClip;
      
      private var m_showMVP:Boolean;
      
      private var m_showShiningFrame:Boolean;
      
      private var m_playerName:F_playerName;
      
      private var m_mcRedBackground:MovieClip;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_playerData:PlayerData;
      
      private var m_relationVec:Vector.<TeamMemberRelationGrid>;
      
      public function TeamEvaluatePlayerItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:TeamMemberRelationGrid = null;
         var _loc1_:int = 0;
         m_mcPlayerHeadHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_mcMonsterDamage = m_content["fla_mcMonsterDamage"] as MovieClip;
         m_mcBossDamage = m_content["fla_mcBossDamage"] as MovieClip;
         m_textDoubleHit = new F_label(m_content["fla_textDoubleHit"] as TextField);
         m_textBossDamage = new F_label(m_content["fla_textBossDamage"] as TextField);
         m_textMonsterDamage = new F_label(m_content["fla_textMonsterDamage"] as TextField);
         m_textEnergy = new F_label(m_content["fla_textEnergy"] as TextField);
         m_mcGetEnergy = m_content["fla_mcGetEnergy"] as MovieClip;
         m_mcMVP = m_content["fla_mcMVP"] as MovieClip;
         m_playerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_playerName.showFrame = true;
         m_mcRedBackground = m_content["fla_mcRedBackground"] as MovieClip;
         m_btnFriend = m_content["fla_btnFriend"] as SimpleButton;
         m_btnFriend.addEventListener("click",onFriend);
         m_showShiningFrame = true;
         this.showShiningFrame = false;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconPosition(-48,-47);
         m_playerFashion.renderBackground(false);
         this.m_mcPlayerHeadHolder.addChild(m_playerFashion);
         m_relationVec = new Vector.<TeamMemberRelationGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(m_content["fla_mcRelation" + _loc1_])
            {
               _loc2_ = new TeamMemberRelationGrid(_loc1_,m_content["fla_mcRelation" + _loc1_]);
               _loc2_.visible = false;
               m_relationVec.push(_loc2_);
            }
            _loc1_++;
         }
      }
      
      public function refreshRelationMark() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_relationVec.length)
         {
            m_relationVec[_loc3_].visible = false;
            _loc3_++;
         }
         if(this.m_playerData)
         {
            _loc1_ = TeamEvaluateControl.getInstance().memberRelationMarkData;
            if(_loc1_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  _loc4_ = _loc1_[_loc5_];
                  if(_loc4_ && _loc4_.id == this.m_playerData.id)
                  {
                     _loc2_ = _loc4_.list;
                     if(_loc2_ && _loc2_.length > 0)
                     {
                        _loc6_ = 0;
                        while(_loc6_ < _loc2_.length)
                        {
                           if(m_relationVec[_loc6_])
                           {
                              m_relationVec[_loc6_].visible = true;
                              m_relationVec[_loc6_].update(_loc2_[_loc6_]);
                           }
                           _loc6_++;
                        }
                     }
                     break;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private function onFriend(param1:MouseEvent) : void
      {
         m_btnFriend.visible = false;
         Send.findFriendByName(m_playerData.name);
      }
      
      public function reset() : void
      {
         this.m_textMonsterDamage.visible = false;
         m_mcMonsterDamage.gotoAndStop(1);
         this.m_textBossDamage.visible = false;
         m_mcBossDamage.gotoAndStop(1);
         this.m_textDoubleHit.visible = false;
         this.m_textEnergy.visible = false;
         m_showShiningFrame = true;
         this.showShiningFrame = false;
         m_mcMVP.visible = false;
         m_mcMVP.gotoAndStop(1);
         this.m_showMVP = false;
         this.m_mcGetEnergy.visible = false;
         this.refresh(0);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:TeammateEvaluate = TeamEvaluateControl.getInstance().evaluateData.getTeammateData(this.m_index);
         if(!_loc4_)
         {
            this.m_content.visible = false;
            return;
         }
         this.m_content.visible = true;
         var _loc5_:PlayerData;
         m_playerData = _loc5_ = GameData.g_playerList.getPlayer(_loc4_.playerId);
         if(_loc5_)
         {
            m_playerFashion.visible = true;
            m_playerFashion.reset(_loc5_);
            m_playerName.update(_loc5_);
            if(m_playerData.id == GameData.g_id)
            {
               m_btnFriend.visible = false;
            }
            else if(GameData.g_friendList.getValue(_loc5_.name))
            {
               m_btnFriend.visible = false;
            }
            else
            {
               m_btnFriend.visible = true;
            }
         }
         else
         {
            m_playerFashion.visible = false;
         }
         if(_loc4_.playerId == GameData.g_id)
         {
            this.showShiningFrame = true;
         }
         var _loc7_:int = _loc4_.base_exp + _loc4_.evaluate_exp + _loc4_.team_exp;
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            if(param1 <= TIME_ARR[_loc6_])
            {
               _loc8_ = int(SPEED_ARR[_loc6_]);
               _loc9_ = int(TIME_ARR[_loc6_]);
               switch(_loc6_ - 1)
               {
                  case 0:
                     _loc3_ = _loc4_.monsterDamage;
                     break;
                  case 1:
                     _loc3_ = _loc4_.bossDamage;
                     break;
                  case 2:
                     _loc3_ = _loc4_.hitnum;
                     break;
                  case 3:
                     _loc3_ = 0;
                     break;
                  case 4:
                     _loc3_ = _loc7_;
               }
               if(_loc3_ > _loc8_)
               {
                  _loc8_ = _loc3_;
               }
               _loc2_ = _loc8_ * param1 / _loc9_;
               if(_loc2_ > _loc3_)
               {
                  _loc2_ = _loc3_;
               }
               this.showValue(_loc6_,_loc2_);
               break;
            }
            param1 -= TIME_ARR[_loc6_];
            switch(_loc6_ - 1)
            {
               case 0:
                  _loc3_ = _loc4_.monsterDamage;
                  break;
               case 1:
                  _loc3_ = _loc4_.bossDamage;
                  break;
               case 2:
                  _loc3_ = _loc4_.hitnum;
                  break;
               case 3:
                  _loc3_ = 0;
                  break;
               case 4:
                  _loc3_ = _loc7_;
            }
            this.showValue(_loc6_,_loc3_);
            _loc6_++;
         }
         this.refreshRelationMark();
      }
      
      private function showValue(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:GodCampBlessDataControl = null;
         var _loc9_:String = null;
         var _loc7_:Number = NaN;
         var _loc3_:int = 0;
         var _loc6_:TeammateEvaluate = TeamEvaluateControl.getInstance().evaluateData.getTeammateData(this.m_index);
         switch(param1 - 1)
         {
            case 0:
               if(TeamEvaluateControl.getInstance().evaluateData.getIsMax(this.m_index,param1 - 1))
               {
                  this.m_textMonsterDamage.htmlText = "<font color=\'#ffff00\'>" + param2.toString() + "<font>";
               }
               else
               {
                  this.m_textMonsterDamage.htmlText = "<font color=\'#ffffff\'>" + param2.toString() + "<font>";
               }
               this.m_textMonsterDamage.visible = true;
               if(param2 == 0)
               {
                  this.m_mcMonsterDamage.gotoAndStop(1);
               }
               else
               {
                  _loc4_ = 100 * param2 / TeamEvaluateControl.getInstance().evaluateData.getTotalByIndex(param1 - 1);
                  this.m_mcMonsterDamage.gotoAndStop(_loc4_);
               }
               break;
            case 1:
               if(TeamEvaluateControl.getInstance().evaluateData.getIsMax(this.m_index,param1 - 1))
               {
                  this.m_textBossDamage.htmlText = "<font color=\'#ffff00\'>" + param2.toString() + "<font>";
               }
               else
               {
                  this.m_textBossDamage.htmlText = "<font color=\'#ffffff\'>" + param2.toString() + "<font>";
               }
               this.m_textBossDamage.visible = true;
               if(param2 == 0)
               {
                  this.m_mcBossDamage.gotoAndStop(1);
               }
               else
               {
                  _loc4_ = 100 * param2 / TeamEvaluateControl.getInstance().evaluateData.getTotalByIndex(param1 - 1);
                  this.m_mcBossDamage.gotoAndStop(_loc4_);
               }
               break;
            case 2:
               if(TeamEvaluateControl.getInstance().evaluateData.getIsMax(this.m_index,param1 - 1))
               {
                  this.m_textDoubleHit.htmlText = "<font color=\'#ffff00\'>" + param2.toString() + "<font>";
                  this.m_textDoubleHit.textField.filters = [new GlowFilter(16711680,1,2,2,10)];
               }
               else
               {
                  this.m_textDoubleHit.htmlText = "<font color=\'#ffffff\'>" + param2.toString() + "<font>";
                  this.m_textDoubleHit.textField.filters = ColorTool.BLACK_BORDER;
               }
               this.m_textDoubleHit.visible = true;
               break;
            case 3:
               if(!this.m_showMVP)
               {
                  this.m_showMVP = true;
                  if(TeamEvaluateControl.getInstance().evaluateData.getIsMVP(this.m_index))
                  {
                     this.m_mcMVP.gotoAndPlay(1);
                     m_mcMVP.visible = true;
                     if(LoadingConf.g_isMobile)
                     {
                        this.m_content.addEventListener("enterFrame",handler);
                     }
                  }
               }
               break;
            case 4:
               _loc5_ = _loc6_.base_exp + _loc6_.evaluate_exp;
               this.m_textEnergy.visible = true;
               if(staticCFG.currentFightArea == 9 && _loc5_ < param2)
               {
                  this.m_textEnergy.htmlText = _loc5_.toString() + "+" + (param2 - _loc5_).toString();
               }
               else if(staticCFG.currentFightArea == 7 && _loc6_.playerId == GameData.me.id)
               {
                  _loc8_ = GodCampBlessDataControl.getInstance();
                  if(_loc8_.checkHaveBuff(2))
                  {
                     _loc7_ = Number(GodCampBlessDataControl.getInstance().getBuffExtraReward(2)[0]);
                     _loc3_ = Math.ceil(param2 * _loc7_);
                     _loc9_ = StringUtil.format("<font color=\'#00ffff\'> (+{0})</font>",_loc3_.toString());
                  }
                  else
                  {
                     _loc9_ = "";
                  }
                  this.m_textEnergy.htmlText = param2.toString() + _loc9_;
               }
               else
               {
                  this.m_textEnergy.htmlText = param2.toString();
               }
               this.m_mcGetEnergy.visible = true;
         }
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcMVP.currentFrame == this.m_mcMVP.totalFrames)
         {
            this.m_content.removeEventListener("enterFrame",handler);
            this.m_mcMVP.stop();
         }
      }
      
      private function set showShiningFrame(param1:Boolean) : void
      {
      }
   }
}

