package ui.test
{
   import control.data.DataBackpackControl;
   import control.test.TestSuonaControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   
   public class TextContentItem
   {
      
      public static const typeArr:Array = ["1 玩家","2 背包里的物品","3 武魂","4 装备（已废除）","5 时装(暂不支持)","6 消耗掉的物品","7 字符串"];
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_txtItemId:TextField;
      
      private var m_mcItemType:MovieClip;
      
      private var m_txtTypeText:TextField;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_txtContentId:TextField;
      
      private var m_txtContentInfo:TextField;
      
      private var m_type:int;
      
      private var m_isOK:Boolean;
      
      public function TextContentItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_id = param2;
         this.getName();
         this.addAllEventListener();
         this.type = this.m_id;
      }
      
      private function getName() : void
      {
         m_mcItemType = this.m_content.fla_mcItemType as MovieClip;
         m_txtTypeText = this.m_mcItemType.fla_txtTypeText as TextField;
         m_txtItemId = this.m_content.fla_txtItemId as TextField;
         m_txtItemId.mouseEnabled = false;
         m_txtItemId.text = this.m_id.toString();
         m_mcItemType.buttonMode = true;
         m_mcItemType.mouseChildren = false;
         m_txtContentId = this.m_content.fla_txtContentId;
         m_txtContentInfo = this.m_content.fla_txtContentInfo;
         m_btnConfirm = this.m_content.fla_btnConfirm;
         (this.m_content.fla_txtConfirmBtnTxt as TextField).mouseEnabled = false;
      }
      
      private function addAllEventListener() : void
      {
         m_mcItemType.addEventListener("click",onChooseType);
         this.m_btnConfirm.addEventListener("click",onConfirm);
      }
      
      private function onChooseType(param1:MouseEvent) : void
      {
         TestSuonaControl.getInstance().onChooseItemType(this);
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.resetInfo();
      }
      
      public function set enable(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
         this.m_txtTypeText.text = typeArr[m_type - 1];
         switch(m_type - 1)
         {
            case 0:
            case 1:
            case 2:
            case 4:
            case 5:
               m_txtContentId.visible = true;
               m_txtContentInfo.visible = true;
               m_txtContentInfo.mouseEnabled = false;
               break;
            case 6:
               m_txtContentId.visible = false;
               m_txtContentInfo.visible = true;
               m_txtContentInfo.mouseEnabled = true;
         }
         this.setDefaultInfo();
      }
      
      private function setDefaultInfo() : void
      {
         switch(this.m_type - 1)
         {
            case 0:
               this.m_txtContentId.text = GameData.g_id.toString();
               break;
            case 1:
            case 2:
               this.m_txtContentId.text = "1";
               break;
            case 5:
               this.m_txtContentId.text = "10010";
               break;
            case 6:
               this.m_txtContentInfo.text = "在这里输入内容";
         }
         this.resetInfo();
      }
      
      private function resetInfo() : void
      {
         var _loc4_:PlayerData = null;
         var _loc1_:PropBaseData = null;
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = int(this.m_txtContentId.text);
         switch(m_type - 1)
         {
            case 0:
               _loc4_ = GameData.g_playerList.getPlayer(_loc2_);
               if(_loc4_)
               {
                  this.m_txtContentInfo.text = _loc4_.name;
                  this.m_isOK = true;
               }
               else
               {
                  this.m_txtContentInfo.text = "没有找到该玩家";
                  this.m_isOK = false;
               }
               break;
            case 1:
               _loc1_ = DataBackpackControl.getInstance().getProp(_loc2_);
               if(_loc1_)
               {
                  this.m_txtContentInfo.text = _loc1_.name;
                  this.m_isOK = true;
               }
               else
               {
                  this.m_txtContentInfo.text = "背包中这个格子里面没有东西";
                  this.m_isOK = false;
               }
               break;
            case 2:
               _loc3_ = SoulModel.getInstance().getSoul(_loc2_);
               if(_loc3_)
               {
                  this.m_txtContentInfo.text = _loc3_.ball.name;
                  this.m_isOK = true;
               }
               else
               {
                  this.m_txtContentInfo.text = "这个格子里没有武魂";
                  this.m_isOK = false;
               }
               break;
            case 4:
               this.m_txtContentInfo.text = "暂时不支持这功能";
               this.m_isOK = false;
               break;
            case 5:
               _loc1_ = GameData.g_propList.getProp(_loc2_);
               if(_loc1_)
               {
                  this.m_txtContentInfo.text = _loc1_.name;
                  this.m_isOK = true;
               }
               else
               {
                  this.m_txtContentInfo.text = "没有这个物品";
                  this.m_isOK = false;
               }
               break;
            case 6:
               this.m_isOK = true;
         }
      }
      
      public function get OK() : Boolean
      {
         return this.m_isOK;
      }
      
      public function addToChatGoods(param1:ChatGoods) : void
      {
         if(this.m_isOK)
         {
            switch(this.m_type - 1)
            {
               case 0:
                  param1.putPlayer(this.m_id,GameData.g_playerList.getPlayer(int(this.m_txtContentId.text)));
                  break;
               case 1:
                  param1.putBackPackItem(this.m_id,DataBackpackControl.getInstance().getProp(int(this.m_txtContentId.text)));
                  break;
               case 2:
                  param1.putSoulBall(this.m_id,int(this.m_txtContentId.text));
                  break;
               case 4:
                  break;
               case 5:
                  param1.putUsedItem(this.m_id,int(this.m_txtContentId.text));
                  break;
               case 6:
                  param1.putStr(this.m_id,this.m_txtContentInfo.text);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("第" + this.m_id + "个项目还不OK啊");
         }
      }
      
      public function get x() : Number
      {
         return this.m_content.x;
      }
      
      public function get y() : Number
      {
         return this.m_content.y;
      }
      
      public function get content() : MovieClip
      {
         return this.m_content;
      }
      
      private function changeTxtToPoint(param1:String) : Point
      {
         var _loc2_:Array = param1.split(",");
         return new Point(int(_loc2_[0]),int(_loc2_[1]));
      }
   }
}

