package ui.newGuide.panel
{
   import animation.ITween;
   import cfg.Global;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import data.MonsterData;
   import data.beast.BeastXmlData;
   import data.soul.SoulModel;
   import render.role.Monster4Story;
   import wx.core.UIComponent;
   
   public class Monster4StoryAnimation extends UIComponent implements ITween
   {
      
      protected var m_monsterData:MonsterData;
      
      protected var m_monsterImage:Monster4Story;
      
      private var m_monsterId:int;
      
      private var _beastXmlData:BeastXmlData;
      
      public function Monster4StoryAnimation()
      {
         super();
         this.addPoorMonster();
      }
      
      public function addPoorMonster() : void
      {
         makeMonsterImage();
      }
      
      public function setMonsterClassId(param1:int) : void
      {
         if(this.m_monsterData)
         {
            this.m_monsterData.classID = param1;
            this.m_monsterImage.reset(this.m_monsterData);
         }
      }
      
      public function setMonsterAct(param1:int) : void
      {
         if(this.m_monsterData)
         {
            this.m_monsterData.actID = param1;
            this.m_monsterImage.reset(this.m_monsterData);
         }
      }
      
      public function resetMonsterData(param1:int) : void
      {
         _beastXmlData = SoulModel.getInstance().getBeastBase().getValue(param1);
         if(_beastXmlData)
         {
            this.setPosition(_beastXmlData.scalePosition);
            this.m_monsterData.classID = _beastXmlData.monId;
         }
         else
         {
            this.m_monsterData.classID = 0;
         }
         this.m_monsterImage.reset(this.m_monsterData);
      }
      
      public function resetMonster(param1:int, param2:int = -1, param3:int = 1) : void
      {
         this.m_monsterData.classID = param1;
         this.m_monsterData.panelDir = param2;
         if(param1 == 420229)
         {
            this.m_monsterData.actID = 70;
         }
         else
         {
            this.m_monsterData.actID = param3;
         }
         this.m_monsterImage.reset(this.m_monsterData);
      }
      
      public function setPosition(param1:Array) : void
      {
         this.scaleX = Number(param1[0]);
         this.scaleY = Number(param1[0]);
         this.x = 65 + int(param1[1]);
         this.y = 155 + int(param1[2]);
      }
      
      protected function makeMonsterImage() : void
      {
         m_monsterData = new MonsterData();
         m_monsterData.h = 0;
         m_monsterData.panelDir = -1;
         m_monsterData.name = "";
         m_monsterData.actID = 1;
         m_monsterData.classID = m_monsterId;
         m_monsterData.x = 0;
         m_monsterData.y = 0;
         m_monsterData.HP = 99999;
         m_monsterData.maxHP = 99999;
         m_monsterImage = new Monster4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_monsterImage.reset(m_monsterData);
         RenderControl.getInstance().addItem(m_monsterImage);
         this.addChild(m_monsterImage);
      }
      
      public function clear() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      override public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         super.destroy();
      }
   }
}

