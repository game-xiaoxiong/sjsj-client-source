package ui.movetostop
{
   import control.pass.PassControl;
   import data.GameData;
   import data.PlayerData;
   import data.passData.DamageData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import wx.core.UIComponent;
   
   public class MoveToStopEvaluatePlayerItem extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_data:PlayerData;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_playerHolder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_textDoubleHit:F_label;
      
      private var m_textHurtCount:F_label;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtVec:Vector.<F_label>;
      
      private var m_mcItem:MovieClip;
      
      private var m_iOrbmentId:int;
      
      private var m_iOrbmentNum:int;
      
      public function MoveToStopEvaluatePlayerItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_index = param2;
         this.initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_textPlayerName.showFrame = true;
         m_btnFriend = m_content["fla_btnFriend"] as SimpleButton;
         m_playerHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconPosition(-49,-65);
         m_playerFashion.renderBackground(false);
         m_playerHolder.addChild(m_playerFashion);
         m_textDoubleHit = new F_label(m_content["fla_textDoubleHit"] as TextField);
         m_gridVec = new Vector.<F_absGrid>();
         m_txtVec = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gridVec.push(new F_absGrid(_loc1_,m_content["fla_mcGrid" + _loc1_]));
            m_txtVec.push(new F_label(m_content["fla_textWinCount" + _loc1_] as TextField));
            _loc1_++;
         }
         if(m_index == 1)
         {
            m_gridVec[2].visible = true;
            m_txtVec[2].visible = true;
         }
         else
         {
            m_gridVec[2].visible = false;
            m_txtVec[2].visible = false;
         }
      }
      
      public function showData() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:Array = null;
         m_data = null;
         var _loc8_:Array = MoveToStopControll.instance.arrEvaluateData;
         var _loc1_:int = 0;
         for each(var _loc10_:Array in _loc8_)
         {
            _loc5_ = int(_loc10_[1]);
            if(_loc5_ == m_index)
            {
               _loc3_ = int(_loc10_[0]);
               if(_loc3_ == GameData.me.id)
               {
                  m_data = GameData.me;
               }
               else
               {
                  m_data = GameData.g_playerList.getPlayer(_loc3_);
               }
               m_iOrbmentId = _loc10_[2];
               m_iOrbmentNum = _loc10_[3];
               if(_loc10_.length > 4)
               {
                  _loc1_ = int(_loc10_[4]);
               }
            }
         }
         if(m_data == null)
         {
            return;
         }
         m_content.visible = true;
         var _loc9_:PropBaseData = GameData.g_propList.getProp(m_iOrbmentId);
         m_gridVec[0].addOrUpdateIcon(_loc9_);
         m_txtVec[0].text = "x" + m_iOrbmentNum;
         this.m_textPlayerName.update(m_data);
         if(m_data.id != GameData.g_id)
         {
            if(GameData.g_friendList.getValue(m_data.name))
            {
               m_btnFriend.visible = false;
            }
            else
            {
               m_btnFriend.visible = true;
            }
            m_btnFriend.addEventListener("click",onFriend);
         }
         else
         {
            m_btnFriend.visible = false;
            m_btnFriend.removeEventListener("click",onFriend);
         }
         this.m_playerFashion.reset(m_data);
         var _loc4_:DamageData = PassControl.getInstance().follow.getRoleDamage(m_data.id);
         if(_loc4_)
         {
            m_textDoubleHit.text = _loc4_.damage.toString();
         }
         var _loc6_:String = MoveToStopControll.instance.getStringByIndexAndKey(m_index,"RewardList");
         var _loc2_:Array = _loc6_.split(/;/);
         _loc5_ = 1;
         for each(var _loc7_:String in _loc2_)
         {
            _loc11_ = _loc7_.split(/,/);
            if(_loc11_ != null)
            {
               _loc9_ = GameData.g_propList.getProp(int(_loc11_[0]));
               m_gridVec[_loc5_].addOrUpdateIcon(_loc9_);
               if(_loc1_ == 1 && _loc9_.itemId == 18162)
               {
                  m_txtVec[_loc5_].text = "x" + _loc11_[1] * 2;
               }
               else
               {
                  m_txtVec[_loc5_].text = "x" + _loc11_[1];
               }
               _loc5_++;
            }
         }
      }
      
      private function onFriend(param1:MouseEvent) : void
      {
         m_btnFriend.visible = false;
         Send.findFriendByName(m_data.name);
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function clear() : void
      {
         m_content.visible = false;
      }
   }
}

